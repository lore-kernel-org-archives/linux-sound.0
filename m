Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797157589;
	b=CywNBR1nARlu50GLIMnAPrmAqznKH5twD74PFXDbf8zSf2xtUiw80TDGvlQIs8fD9x5q
	 Ied5kEIxB1jMadN9S+XQDgQZ31FIdLNnD2VSzPSW36jWXRcQ4EGBRCNW01zMZZDdHxtus
	 mCi1J8gCHeO74uMoaBlfpqLwGc7GehC1qEXFaJE0bDEVrTuXW6XguNjfi0aCjI2mJrXIK
	 sFkkEhsh65YZHhEhw3+ozA+azpuUW6LvBiKwriwgWmKRnPyToy62efmYRqudlnhUz0F5N
	 x8nTkCM1/7H2bU44fe+NEcjIPGaFZOlhHD8LL+jhV7CxzbWnvcX4G7e3pIGcGaMA/FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797157589;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ks1e23zu7vr5Y1QPYcCO3giIO7j+UgCMdQYY3U1KPUw=;
	b=35xOJiBXgAE9Pm9ztkvYs8XsurmfI62lujoPYsQl8KIJquYpUUT89WiPKJnuD7xYYm7c
	 DQTnZVyptrZlh7IOGp1wAP13ta8Jzc75zwGkp87gKchLvJAzZtx+8buy1fBg+uuwHwakp
	 NTETXnWJt+4vSx6Gf3Y+sT0ylJn3LVaL6ihQniMlqvipi+JUcWR+HNvsFvRGq4LF+4X/7
	 YVEhCy9xAPPxVvxO1p/CxI/J7Tr6PnuWzKP7C21jIoP4QiCmoufvqnKz7IqD3hxvOsnTE
	 94Fj5ptmpb6esxuk5nPjUF9S/KajOuyHSTA8qEVzSlyaVtMh8sY/XzAHYkXJXOB7eWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oC5TYBun;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D53C2606A32E;
	Sun, 13 Dec 2026 10:26:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oC5TYBun
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7123C1F01568;
	Sun, 13 Dec 2026 10:26:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797157589;
	bh=Ks1e23zu7vr5Y1QPYcCO3giIO7j+UgCMdQYY3U1KPUw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oC5TYBunl76ShXZX0GAcowDEJSmzTPBJCqqrpkslYHIW9gzh5P5FnBkzRey/saozs
	 LPUybDsl7bhxISBBBHbr72Sh8Qblb0Yirwjj1tGIkgMFrCkbnclWTayqg3I7P6PrVQ
	 +5Lbfhyy7wMWhfwBMuTYaUe6CA2D1ueiO8FHECz+A5gw2k0ZhFOLSnpBR1o6ygr/rr
	 +XkBQJ0mQyrXegwXVcBaNzJ+PFQZoRvVntPm7Myz6YZFOygdlMaB5LrM5BQM50f3F3
	 p5hNGTRj91R5/Exz4w0F50/3McNSa4rDILgJIw72hjoOZInHOea2kVOvXeBBfPjQcv
	 kt8q4c+Gg2QBg==
Message-ID: <sashiko-outbox-266633@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 10/11] ASoC: codecs: Add NXP TFA9873 and TFA9874
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213-aries-audio-v1-10-686258d9d0d8@yahoo.com>
References: <20261213-aries-audio-v1-0-686258d9d0d8@yahoo.com>
 <20261213-aries-audio-v1-10-686258d9d0d8@yahoo.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 10:26:29 +0000

Thank you for your contribution! Sashiko AI review found 16 potential
issues to consider:
- [Medium] ASoC: tfa9873: codec uses DAPM SPK widget instead of OUTPUT
  pin
- [Medium] ASoC: tfa9873: ignored regmap errors and uninitialized reads
- [Medium] ASoC: tfa9873: missing fw->size bounds check for ndev table
- [Medium] ASoC: tfa9873: integer underflow and wrap bypass bounds
  checks in cnt_ptr()
- [Medium] ASoC: tfa9873: cnt_str() fails to reject non-NUL-terminated
  strings
- [Medium] ASoC: tfa9873: unaligned pointer dereferences in container
  parser
- [Medium] ASoC: tfa9873: uninitialized val written in
  tfa9873_apply_optimal()
- [Medium] ASoC: tfa9873: tfa9873_mute() sleeps 20 ms for dev_dbg()
  without muting
- [Medium] ASoC: tfa9873: 24-bit offset wrap in cnt_ptr() allows OOB
  read
- [Medium] ASoC: tfa9873: synchronous request_firmware() in probe stalls
  boot
- [Medium] ASoC: tfa9873: unchecked read and missing key relock in
  tfa9873_apply_optimal()
- [Medium] ASoC: tfa9873: raw write to SYS_CTRL0 clobbers defaults in
  tfa9873_i2c_probe()
- [Medium] ASoC: tfa9873: AMPE not gated on mute and I2C errors ignored
  on power-on
- [Low] ASoC: tfa9873: missing select FW_LOADER in Kconfig
- [Low] ASoC: tfa9873: uninitialized st[4] logged after unchecked
  regmap_read()
- [Low] ASoC: tfa9873: OF-only match/property calls break ACPI PRP0001
  probe
--

commit 2eb7a0262aebc58061bec1ed4a11d6d028c0c23d
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

ASoC: codecs: Add NXP TFA9873 and TFA9874

This commit adds an ASoC codec driver for the NXP TFA9873 and TFA9874
mono class-D speaker amplifiers.  Board and speaker profile settings are
loaded from an NXP container firmware file and applied each time the
amplifier powers up.

> diff --git a/sound/soc/codecs/Kconfig b/sound/soc/codecs/Kconfig
> index e09d8c5d03f76..21d241d377f8b 100644
> --- a/sound/soc/codecs/Kconfig
> +++ b/sound/soc/codecs/Kconfig

[ ... ]

> @@ -2397,6 +2398,16 @@ config SND_SOC_TFA9879
>  	tristate "NXP Semiconductors TFA9879 amplifier"
>  	depends on I2C
> =20
> +config SND_SOC_TFA9873
> +	tristate "NXP TFA9873/TFA9874 speaker amplifiers"
> +	depends on I2C
> +	select REGMAP_I2C

[Severity: Low]
Should SND_SOC_TFA9873 select FW_LOADER?  tfa9873_i2c_probe()
unconditionally calls request_firmware(), which compiles to a stub
returning -EINVAL when FW_LOADER is disabled or built as a module while
this driver is built-in, causing probe to always fail.

> diff --git a/sound/soc/codecs/tfa9873.c b/sound/soc/codecs/tfa9873.c
> new file mode 100644
> index 0000000000000..0924ad181406a
> --- /dev/null
> +++ b/sound/soc/codecs/tfa9873.c

[ ... ]

> +static void tfa9873_write_list(struct tfa9873 *tfa, const struct tfa_bf =
*l,
> +			       unsigned int n)
> +{
> +	unsigned int i;
> +
> +	for (i =3D 0; i < n; i++)
> +		tfa9873_write_bf(tfa, &l[i]);
> +}

[Severity: Medium]
Should tfa9873_write_list() and the other regmap callers propagate I2C
errors instead of discarding them?

tfa9873_write_list(), tfa9873_apply_optimal(), the setup writes in
tfa9873_power_on(), the AMPE clear in tfa9873_spk_event(), and the
power-down write in tfa9873_i2c_probe() all ignore regmap return codes.
If an I2C transfer fails during power-on, tfa9873_power_on() still clears
TFA9873_PWDN and can return 0 with incomplete TDM, boost, or protection
settings.

> +/* Unlock the hidden registers and apply the revision specific settings.=
 */
> +static void tfa9873_apply_optimal(struct tfa9873 *tfa)
> +{
> +	unsigned int val, i;
> +
> +	if (!tfa->num_opt)
> +		return;
> +
> +	regmap_write(tfa->regmap, 0x0f, 0x5a6b);
> +	regmap_read(tfa->regmap, 0xfb, &val);
> +	regmap_write(tfa->regmap, 0xa0, val ^ 0x005a);

[Severity: Medium]
Can regmap_write() to register 0xa0 send uninitialized stack data here?

Because regmap_read() leaves val untouched on failure, an I2C read error
on 0xfb leaves val uninitialized before val ^ 0x005a is written to 0xa0,
silently breaking the hidden-register unlock.

> +	/* key2 */
> +	regmap_write(tfa->regmap, 0x0f, 0x5a6b);
> +	regmap_write(tfa->regmap, 0xa1, 0x5a);
> +	regmap_write(tfa->regmap, 0x0f, 0);
> +
> +	for (i =3D 0; i < tfa->num_opt; i++)
> +		regmap_write(tfa->regmap, tfa->opt[i].reg, tfa->opt[i].val);
> +}

[Severity: Medium]
Is clearing register 0x0f before writing tfa->opt[] and leaving 0xa0 and
0xa1 unlocked intentional?

In the sibling tfa9865_init() sequence, register 0x0f stays unhidden
across the register table writes, and 0xa1, 0xa0, and 0x0f are all cleared
afterwards to re-lock the hidden registers.  Clearing 0x0f early may drop
protected writes in tfa->opt[] or leave key1 and key2 permanently
unlocked.

> +static int tfa9873_power_on(struct tfa9873 *tfa)
> +{
> +	unsigned int st[4];
> +	int ret;
> +
> +	tfa9873_apply_optimal(tfa);
> +
> +	/*
> +	 * (Re)apply the board settings. No I2CR soft reset here: the chip
> +	 * drops I2C writes for a while after it, losing part of the setup.
> +	 */
> +	tfa9873_write_list(tfa, tfa->init, tfa->num_init);
> +	tfa9873_write_list(tfa, tfa->prof, tfa->num_prof);
> +
> +	regmap_set_bits(tfa->regmap, TFA9873_SYS_CTRL1, TFA9873_MANSCONF);
> +	regmap_set_bits(tfa->regmap, TFA9873_SYS_CTRL0, TFA9873_AMPE);
> +	/* leaves power-down once the I2S clocks run */
> +	ret =3D regmap_clear_bits(tfa->regmap, TFA9873_SYS_CTRL0, TFA9873_PWDN);

[Severity: Medium]
Should TFA9873_AMPE be gated on both DAPM power and DAI mute state instead
of being enabled unconditionally in POST_PMU?

__soc_pcm_prepare() runs DAPM STREAM_START before unmute, and
soc_pcm_hw_clean() mutes before stopping DAPM.  With use_pmdown_time =3D 1
and a no-op mute in tfa9873_mute(), AMPE stays enabled without I2S clocks
across the pmdown delay and during suspend mute, which can cause audible
pops.  Gating AMPE on both powered and unmuted (as in tfa9865_update_ampe())
would avoid this.

> +	regmap_read(tfa->regmap, TFA9873_STATUS0, &st[0]);
> +	regmap_read(tfa->regmap, TFA9873_STATUS1, &st[1]);
> +	regmap_read(tfa->regmap, TFA9873_STATUS3, &st[2]);
> +	regmap_read(tfa->regmap, TFA9873_STATE, &st[3]);
> +	dev_dbg(tfa->dev, "on: status %04x %04x %04x state %04x\n",
> +		st[0], st[1], st[2], st[3]);
> +	return ret;
> +}

[Severity: Low]
Can dev_dbg() log uninitialized stack values from st[] here and in
tfa9873_mute()?

Both functions leave st[4] uninitialized and ignore the return values of
the four regmap_read() calls.  If any I2C read fails, the corresponding
element of st[] remains uninitialized when passed to dev_dbg().

[ ... ]

> +static const struct snd_soc_dapm_widget tfa9873_dapm_widgets[] =3D {
> +	SND_SOC_DAPM_SPK("Speaker", NULL),
> +	SND_SOC_DAPM_OUT_DRV_E("Amp", SND_SOC_NOPM, 0, 0, NULL, 0,
> +			       tfa9873_spk_event,
> +			       SND_SOC_DAPM_POST_PMU | SND_SOC_DAPM_PRE_PMD),
> +	SND_SOC_DAPM_AIF_IN("AIFINL", "Playback", 0, SND_SOC_NOPM, 0, 0),
> +};

[Severity: Medium]
Should this codec expose a SND_SOC_DAPM_OUTPUT pin instead of a card-level
SND_SOC_DAPM_SPK("Speaker", NULL) widget?

In sound/soc/soc-dapm.c, snd_soc_dapm_new_control_unlocked() always marks
snd_soc_dapm_spk as SND_SOC_DAPM_EP_SINK, and dapm_update_widget_flags()
only clears sink endpoint status when routed to a card-level speaker
widget for snd_soc_dapm_output.  When a machine driver routes this codec
to a card-level Speakers widget with SOC_DAPM_PIN_SWITCH, disabling the
pin switch leaves the codec-internal Speaker widget active so the
amplifier cannot power down.  Because the widget name becomes part of the
DT audio-routing ABI, switching to SND_SOC_DAPM_OUTPUT("OUT") (as in
tfa9865 and tfa989x) should happen before merging.

[ ... ]

> +static int tfa9873_mute(struct snd_soc_dai *dai, int mute, int stream)
> +{
> +	struct tfa9873 *tfa =3D snd_soc_component_get_drvdata(dai->component);
> +	unsigned int st[4];
> +
> +	if (mute)
> +		return 0;
> +
> +	/* the clocks run now: report where the state machine got */
> +	msleep(20);
> +	regmap_read(tfa->regmap, TFA9873_STATUS0, &st[0]);
> +	regmap_read(tfa->regmap, TFA9873_STATUS1, &st[1]);
> +	regmap_read(tfa->regmap, TFA9873_STATUS3, &st[2]);
> +	regmap_read(tfa->regmap, TFA9873_STATE, &st[3]);
> +	dev_dbg(tfa->dev, "running: status %04x %04x %04x state %04x\n",
> +		st[0], st[1], st[2], st[3]);
> +	return 0;
> +}

[Severity: Medium]
Should tfa9873_mute() avoid an unconditional 20 ms sleep and four I2C
reads that only feed dev_dbg()?

__soc_pcm_prepare() and snd_soc_playback_digital_mute() call this callback
sequentially for each amplifier on the link on every playback start, xrun
recovery, and resume.  On stereo or quad setups, this adds 20 ms times the
amplifier count of latency and four I2C reads per amp even with debug
logging disabled, while performing no hardware mute/unmute.
tfa9873_power_on() also issues four unconditional status reads solely for
dev_dbg().

[ ... ]

> +static const void *cnt_ptr(const struct firmware *fw, u32 desc, u32 len)
> +{
> +	u32 ofs =3D desc & 0xffffff;
> +
> +	if (ofs + len > fw->size)
> +		return NULL;
> +	return fw->data + ofs;
> +}

[Severity: Medium]
Can 32-bit overflow in ofs + len and underflow in pn =3D pl[0] - 1 bypass
the bounds check in cnt_ptr()?

When a matching profile has pl[0] =3D=3D 0, pn underflows to 0xffffffffU and
4 * pn wraps to 0xfffffffcU.  Inside cnt_ptr(), ofs + len then wraps in
32-bit unsigned arithmetic to ofs - 4, which passes the fw->size check and
hands 0xffffffffU to devm_kcalloc() in cnt_collect(), triggering a large
allocation warning and probe failure.  Checking pl[0] >=3D 1 and using
check_add_overflow() or size_t arithmetic in cnt_ptr() avoids this.

> +static const char *cnt_str(const struct firmware *fw, u32 desc)
> +{
> +	const char *s =3D cnt_ptr(fw, desc, 1);
> +
> +	if (!s || !strnlen(s, fw->size - (desc & 0xffffff)))
> +		return "";
> +	return s;
> +}

[Severity: Medium]
Does cnt_str() fail to reject non-NUL-terminated strings?

When no NUL byte appears before the end of the firmware buffer, strnlen()
returns maxlen (>=3D 1), so !strnlen(...) is false and cnt_str() returns the
unterminated pointer s.  The caller then passes it to strcmp(), which can
read past fw->data + fw->size and fault on a vmap guard page.  Checking
strnlen(s, maxlen) =3D=3D maxlen (or memchr(s, 0, maxlen) =3D=3D NULL) catc=
hes
unterminated strings.

> +/* Collect bitfield items of a list, stopping at a "default" marker. */
> +static int cnt_collect(struct tfa9873 *tfa, const struct firmware *fw,
> +		       const __le32 *items, unsigned int n,
> +		       struct tfa_bf **out, unsigned int *num)
> +{
> +	struct tfa_bf *l;
> +	unsigned int i, k =3D 0;
> +
> +	l =3D devm_kcalloc(tfa->dev, n, sizeof(*l), GFP_KERNEL);
> +	if (!l)
> +		return -ENOMEM;
> +
> +	for (i =3D 0; i < n; i++) {
> +		u32 d =3D le32_to_cpu(items[i]);
> +		const __le16 *bf;
> +
> +		if (d >> 24 =3D=3D DSC_DEFAULT)
> +			break;
> +		if (d >> 24 !=3D DSC_BITFIELD)
> +			continue;
> +		bf =3D cnt_ptr(fw, d, 4);
> +		if (!bf)
> +			return -EINVAL;
> +		l[k].value =3D le16_to_cpu(bf[0]);
> +		l[k].field =3D le16_to_cpu(bf[1]);
> +		k++;
> +	}

[Severity: Medium]
Can le32_to_cpu(items[i]) and le16_to_cpu(bf[0..1]) perform unaligned
memory accesses?

cnt_ptr() returns pointers at arbitrary byte offsets inside fw->data, and
items[j] in tfa9873_parse_container() has the same issue.  On
strict-alignment architectures or under UBSAN, dereferencing those
pointers directly instead of using get_unaligned_le32() and
get_unaligned_le16() can fault.

[ ... ]

> +static int tfa9873_parse_container(struct tfa9873 *tfa,
> +				   const struct firmware *fw, u8 addr,
> +				   const char *profile)
> +{
> +	const u8 *d =3D fw->data;
> +	unsigned int ndev, i, j;
> +
> +	/* header: id[2] ver[2] sub[2] size rev... ndev @40, index @46 */
> +	if (fw->size < 46 || memcmp(d, "PM", 2))
> +		return -EINVAL;
> +	ndev =3D get_unaligned_le16(d + 40);
> +
> +	for (i =3D 0; i < ndev; i++) {
> +		u32 desc =3D get_unaligned_le32(d + 46 + 4 * i);

[Severity: Medium]
Is there a missing fw->size check for the ndev table starting at offset 46?

Only fw->size < 46 is checked before looping over ndev (up to 65535) and
reading d + 46 + 4 * i.  A truncated or malformed container file causes an
out-of-bounds read past fw->data + fw->size, which can hit the vmap guard
page and oops during probe.

> +		n =3D dev[0];
> +		items =3D cnt_ptr(fw, desc + 12, 4 * n);
> +		if (!items)
> +			return -EINVAL;
> +
> +		ret =3D cnt_collect(tfa, fw, items, n, &tfa->init,
> +				  &tfa->num_init);
> +		if (ret)
> +			return ret;
> +
> +		for (j =3D 0; j < n; j++) {
> +			u32 p =3D le32_to_cpu(items[j]);
> +			const u8 *pl =3D cnt_ptr(fw, p, 8);
> +			unsigned int pn;
> +
> +			if (p >> 24 !=3D DSC_PROFILE || !pl)
> +				continue;
> +			if (strcmp(cnt_str(fw, get_unaligned_le32(pl + 4)),
> +				   profile))
> +				continue;
> +			pn =3D pl[0] - 1;
> +			if (!cnt_ptr(fw, p + 8, 4 * pn))
> +				return -EINVAL;
> +			return cnt_collect(tfa, fw, (const __le32 *)(pl + 8),
> +					   pn, &tfa->prof, &tfa->num_prof);
> +		}

[Severity: Medium]
Can adding +12 or +8 before cnt_ptr() masks with 0xffffff wrap the offset
and allow an out-of-bounds read?

If a container larger than 16 MiB has (p & 0xffffff) >=3D 0xfffff8,
cnt_ptr(fw, p + 8, 4 * pn) masks (p + 8) & 0xffffff down to 0..7 and
validates the start of the buffer, while cnt_collect() still dereferences
the unwrapped pointer pl + 8 past fw->data + fw->size.  Similarly,
desc + 12 wraps to offset 0..11 when (desc & 0xffffff) >=3D 0xfffff4.
Validating the full 12 + 4 * n or 8 + 4 * pn span from the base offset
avoids the 24-bit wrap.

[ ... ]

> +	if ((rev & 0xff) !=3D (uintptr_t)of_device_get_match_data(dev))
> +		return dev_err_probe(dev, -ENODEV, "unknown revision %#x\n", rev);

[Severity: Low]
Does using of_device_get_match_data() and of_property_read_string() break
ACPI PRP0001 probing?

Because tfa9873_i2c_driver sets .of_match_table with no .acpi_match_table,
i2c_device_match() can match ACPI PRP0001 devices where dev->of_node is
NULL.  of_device_get_match_data() then returns NULL, causing the revision
check to fail with -ENODEV, and firmware-name is not read on non-DT
firmware nodes.  Using i2c_get_match_data(i2c) (or
device_get_match_data(dev)) and device_property_read_string() handles both
DT and ACPI.

[ ... ]

> +	of_property_read_string(dev->of_node, "firmware-name", &fw_name);
> +	ret =3D request_firmware(&fw, fw_name, dev);

[Severity: Medium]
Can synchronous request_firmware() in tfa9873_i2c_probe() stall or fail
boot when the driver is built-in?

tfa9873_i2c_driver leaves .probe_type at the default synchronous setting,
so when CONFIG_SND_SOC_TFA9873=3Dy probe runs during device_initcall before
rootfs is mounted.  Without embedded firmware, request_firmware() fails
permanently, and with CONFIG_FW_LOADER_USER_HELPER_FALLBACK=3Dy it blocks
the initcall thread for 60 seconds per amplifier.  Setting .probe_type =3D
PROBE_PREFER_ASYNCHRONOUS or using request_firmware_nowait() avoids
stalling boot.

[ ... ]

> +	regmap_write(tfa->regmap, TFA9873_SYS_CTRL0, TFA9873_PWDN);

[Severity: Medium]
Does regmap_write(tfa->regmap, TFA9873_SYS_CTRL0, TFA9873_PWDN) clobber
the reset-default control bits in bits 15:1 of SYS_CTRL0?

Because tfa9873_power_on() does not reset the chip and applies container
settings with regmap_update_bits(), any non-zero reset defaults in
SYS_CTRL0 bits 15:1 not rewritten by the container remain permanently
zeroed; regmap_set_bits() would preserve them as in tfa9865_init().
Also, when the optional reset GPIO is absent, probe never issues a
TFA9873_I2CR soft reset while still sleeping 6 to 8 ms unconditionally.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-audi=
o-v1-0-686258d9d0d8@yahoo.com?part=3D10
