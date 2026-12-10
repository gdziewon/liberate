On openSUSE, kernel 7.3.6-2-default, to achive full access to both SPI flashes via flashrom -p internal, I had to:

```bash
echo intel-spi | sudo tee /sys/bus/platform/drivers/intel-spi/unbind
```

and add then, via boot args:
```
iomem=relaxed strictdevmem=0
```
