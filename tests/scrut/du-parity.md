---
shell: tests/scrut/fixture
---

# du(1) parity

Without its own metric flags, moira must print what the macOS `du` prints for the same flags.
Each case runs both over the same tree and expects an empty diff, with moira's name in its
messages read as du's.

## Setup

```scrut
$ du_parity() {
>   du "$@" >expected.out 2>&1
>   moira "$@" 2>&1 | sed 's/^moira:/du:/' >actual.out
>   diff expected.out actual.out
> }
```

The tree holds files of distinct sizes at several depths, a hard link, a symlink and an
empty directory.

```scrut
$ fill() { mkdir -p "$(dirname "$1")" && head -c "$2" /dev/zero | tr '\0' m >"$1"; }
```

```scrut
$ fill tree/small 100 && fill tree/sub/mid 1500000 && fill tree/big 3145728 &&
> ln tree/big tree/big.link && fill tree/obj.o 5000 && ln -s small tree/link &&
> fill tree/deep/a/b/c/file 20000 && mkdir tree/empty && sync
```

## Hierarchy and depth

```scrut
$ du_parity tree
```

```scrut
$ du_parity -a tree
```

```scrut
$ du_parity -s tree tree/sub
```

```scrut
$ du_parity -d 1 tree
```

```scrut
$ du_parity -d2 tree
```

## Units

```scrut
$ du_parity -k tree
```

```scrut
$ du_parity -m -d 1 tree
```

```scrut
$ du_parity -g -s tree
```

```scrut
$ du_parity -ah tree
```

```scrut
$ du_parity -s --si tree
```

```scrut
$ BLOCKSIZE=1K du_parity -s tree
```

```scrut
$ du_parity -s -B 4096 tree
```

```scrut
$ du_parity -a -B 1000 tree
```

```scrut
$ du_parity -a -A -B 1000 tree
```

## Counting

A hard-linked file is counted and shown once unless `-l` asks for every link.

```scrut
$ du_parity -sl tree
```

```scrut
$ du_parity -c tree/small tree/sub
```

```scrut
$ du_parity -sA tree
```

```scrut
$ du_parity -aA tree
```

## Selection

```scrut
$ du_parity -a -I '*.o' tree
```

```scrut
$ du_parity -a -t 1M tree
```

```scrut
$ du_parity -sx tree
```

## Symlinks

```scrut
$ du_parity tree/link
```

```scrut
$ du_parity -H tree/link
```

```scrut
$ du_parity -aL tree
```

## Errors

```scrut
$ du_parity -s tree/missing
```
