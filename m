Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236799;
	b=v5REIfrvUs3oZRIOpUr1jewe9xv9drjEC1rVjYp2KcieNttw8RukdhJjKDcsXtO/e7wG
	 izR1CqVze6Nw3RXt3GxVkdACsH3TibP2n6+FclpljFZ8Qj72nph6bk+B38AlRGslzWGO9
	 iRvnPiDOkBbda6E2nMYNsXlP/6t54ix5Mp9i0oQwB/f6XcFdXrqgbiT5ufUbUe5kl401e
	 9P8gR+enuClwxSnhkzXcE8p1Mtjvnazb5fwTJhgw6UdjUkHNGvKxIFSb4mGkOtGzaHQp/
	 uZpy7cGPzjfEQ5SW5kanF6T1dbGvM5Z+e21GqK1dcmY4T9QRWuQz6R00SE+dX3qKpyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236799;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=goFYudeo/FfHYMrdtwLilGGJpRNROStSCeac10CmgDw=;
	b=NMVk7L3NUerzlqvt6N5YbwI2Ki/QmodTElgltSvJerOsrmgyl6YzaLnxFTyZUVNMbDBn
	 5kxxx0WQdZFTEu/QChyLGtLtQwCBzlzmzbGpQBZdXgTEvPWCNeRGVs/wf+pZcMEV47+Px
	 6FG50lJbOezHUhnp3q+PWzuxcJ5DslmI0gwo2naWRv4+18/4QNCD2CWf0wV7Tahklti+I
	 sd4hrGRk/V1LGOBwMuADpEoR7gcdrZD311jKy6umrJHyRo3pPlSOx+02rYaN5gG2GLfVq
	 OMVSaoYgWS0VBKUh8MK72pYnL8/314hMz7/yUJMjUfQaBa/gu9s0AmSe5kR1q6piYxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=olPlJLcr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EC33606A327
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 08:26:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=olPlJLcr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5828B1F00936;
	Mon, 14 Dec 2026 08:26:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797236799;
	bh=goFYudeo/FfHYMrdtwLilGGJpRNROStSCeac10CmgDw=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=olPlJLcr5vyEpbQTFOke8HdFQ//IldmrTsP9k03gjEOcNYYYVtgF7Gtdz8ADN33Y/
	 AGIKx4CKbjm7W5l8IV7SBR/NkPrd3QjY81yiN3wEstytVdzwjU1Wvz0zT/yZR6Ynie
	 dgPZ+SZrKFl/xu4XfwVlgPPQlmJeu2C29OPFzgPiop6K07u81x1ImQsPL6E3WMIZ8z
	 E81z9K8bwB+Nn1Peb6G2nyjzQP4X6rNPb4X6Ng0XCdf+cDjTtCLaRwNdEYp6F/nhDk
	 xQ2Klfr2/JT7+NJnqtUHJXKCaa6iOywIM6wZn9rEvOgOjY//ECvfrkxNakJrDWil3Z
	 tdDGQsExIfevw==
Message-ID: <sashiko-outbox-268097@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: fsl_xcvr: Set the eARC RX PLL rate based on
 sample rate
Reply-To: sashiko-reviews@lists.linux.dev
To: shengjiu.wang@oss.nxp.com, linux-sound@vger.kernel.org
In-Reply-To: <20261214081435.2822997-1-shengjiu.wang@oss.nxp.com>
References: <20261214081435.2822997-1-shengjiu.wang@oss.nxp.com>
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
Date: Mon, 14 Dec 2026 08:26:39 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] ASoC: fsl_xcvr: unversioned firmware ABI break for eARC RX PLL
  ownership
- [Medium] ASoC: fsl_xcvr: eARC RX PLL selection in fsl_xcvr_prepare()
  ignores channels
- [Medium] ASoC: fsl_xcvr: regmap_phy flat cache desyncs PHY_CTRL with
  M0+ firmware
- [Medium] ASoC: fsl_xcvr: fsl_xcvr_en_phy_pll() leaks stale PHY_CTRL
  mode bits
- [Medium] ASoC: fsl_xcvr: fsl_xcvr_en_phy_pll() ignores AI bus regmap
  errors
- [Medium] ASoC: fsl_xcvr: fsl_xcvr_prepare() powers down PLL while
  RX_CMDC_RESET clear
--

commit 4a07b5c9ebe2b4b5b31f36bcf97ce8e12b5c9472
Author: Shengjiu Wang <shengjiu.wang@nxp.com>

ASoC: fsl_xcvr: Set the eARC RX PLL rate based on sample rate

This patch programs the i.MX8MP eARC RX PHY PLL from fsl_xcvr_prepare(),
selecting 652 MHz for 32 kHz capture and 1.3 GHz for other sample rates,
and enables the eARC RX differential receiver and common-mode bits in
FSL_XCVR_PHY_CTRL.

> diff --git a/sound/soc/fsl/fsl_xcvr.c b/sound/soc/fsl/fsl_xcvr.c
> index a65ce9b87495d..7fc166ae22121 100644
> --- a/sound/soc/fsl/fsl_xcvr.c
> +++ b/sound/soc/fsl/fsl_xcvr.c

[ ... ]

> @@ -488,7 +489,7 @@ static int fsl_xcvr_en_phy_pll(struct fsl_xcvr *xcvr,=
 u32 freq, bool tx)
>  		return -EINVAL;
>  	}
> =20
> -	if (xcvr->mode =3D=3D FSL_XCVR_MODE_EARC) { /* eARC mode */
> +	if (xcvr->mode =3D=3D FSL_XCVR_MODE_EARC && tx) { /* eARC TX */
>  		/* PHY: CTRL_SET: TX_DIFF_OE, PHY_EN */
>  		regmap_set_bits(xcvr->regmap_phy, FSL_XCVR_PHY_CTRL,
>  				FSL_XCVR_PHY_CTRL_TSDIFF_OE |
> @@ -496,6 +497,12 @@ static int fsl_xcvr_en_phy_pll(struct fsl_xcvr *xcvr=
, u32 freq, bool tx)
>  		/* PHY: CTRL2_SET: EARC_TX_MODE */
>  		regmap_set_bits(xcvr->regmap_phy, FSL_XCVR_PHY_CTRL2,
>  				FSL_XCVR_PHY_CTRL2_EARC_TXMS);
> +	} else if (xcvr->mode =3D=3D FSL_XCVR_MODE_EARC) { /* eARC RX */
> +		/* PHY: CTRL_SET: RX_DIFF_IE, RX_CM_EN, PHY_EN */
> +		regmap_set_bits(xcvr->regmap_phy, FSL_XCVR_PHY_CTRL,
> +				FSL_XCVR_PHY_CTRL_RX_DIFF_IE |
> +				FSL_XCVR_PHY_CTRL_RX_CM_EN |
> +				FSL_XCVR_PHY_CTRL_PHY_EN);

[Severity: Medium]
Can this regmap_set_bits() call on FSL_XCVR_PHY_CTRL desynchronize with
the M0+ firmware?

fsl_xcvr_regmap_phy_cfg uses REGCACHE_FLAT with no volatile_reg callback,
and fsl_xcvr_runtime_resume() syncs regmap_phy before releasing M0+ from
reset.  On the first eARC RX prepare, _regmap_update_bits() reads the
cached default and writes the full FSL_XCVR_PHY_CTRL word, clobbering any
bits M0+ modified.

On subsequent prepares, the cache already has these bits set, so regmap
skips the hardware write even if M0+ cleared them or re-initialized the
PHY after runtime resume.

[Severity: Medium]
Should this also clear conflicting mode bits in FSL_XCVR_PHY_CTRL?

Nothing in the driver clears FSL_XCVR_PHY_CTRL mode bits during
fsl_xcvr_shutdown() or fsl_xcvr_mode_put().  Because regmap_phy uses
REGCACHE_FLAT and fsl_xcvr_runtime_resume() syncs it back to hardware,
switching XCVR Mode between eARC RX and SPDIF or ARC RX leaves
FSL_XCVR_PHY_CTRL_RX_DIFF_IE (or SPDIF_EN and ARC_MODE_* bits from a
previous mode) permanently set.

[Severity: Medium]
Will fsl_xcvr_en_phy_pll() silently hide AI bus timeouts from
fsl_xcvr_prepare()?

Both regmap_pll and regmap_phy write through fsl_xcvr_ai_write(), which
returns -ETIMEDOUT on poll timeout.  Because fsl_xcvr_en_phy_pll()
discards those return values and returns 0, fsl_xcvr_prepare() proceeds
to clear CMDC_RESET with an unprogrammed PLL/PHY.

In addition, _regmap_write() updates REGCACHE_FLAT before invoking
reg_write(), so an ignored timeout leaves the cache poisoned and causes
later regmap_set_bits() retries to skip the hardware write.

[ ... ]

> @@ -651,6 +658,21 @@ static int fsl_xcvr_prepare(struct snd_pcm_substream=
 *substream,
>  				dev_err(dai->dev, "Failed to clr TX_DPTH: %d\n", ret);
>  				return ret;
>  			}
> +
> +			/*
> +			 * Program the eARC RX reference/CDR PLL from the
> +			 * driver instead of relying on the M0+ firmware fixed 1.3 GHz.
> +			 * A single fixed PLL mis-centers the CDR sampling window at
> +			 * 32kHz sample rates and causes intermittent bit errors. Use a
> +			 * lower PLL for 32kHz, 1.3 GHz otherwise.
> +			 */
> +			ret =3D fsl_xcvr_en_phy_pll(xcvr,
> +						  (r =3D=3D 32000) ? 652000000 : 1300000000,
> +						  tx);
> +			if (ret < 0) {
> +				dev_err(dai->dev, "Failed to set eARC RX PLL: %d\n", ret);
> +				return ret;
> +			}
>  		}
> =20
>  		/* clear CMDC RESET */

[Severity: High]
Does this break compatibility with existing imx/xcvr/xcvr-imx8mp.bin
firmware and older kernels?

fsl_xcvr_imx8mp_data still requests the unversioned
imx/xcvr/xcvr-imx8mp.bin and fsl_xcvr_load_firmware() does not check
firmware version or capabilities.  With existing firmware, M0+ is already
running after fsl_xcvr_runtime_resume() and will overwrite the 652 MHz
PLL setting back to 1.3 GHz while contending on the AI bus.

Conversely, updating imx/xcvr/xcvr-imx8mp.bin in linux-firmware to stop
configuring the eARC RX PLL and PHY will break eARC RX on older kernels
that never call fsl_xcvr_en_phy_pll() in eARC mode.  Using a versioned
firmware filename with fallback or checking a firmware version would keep
both combinations working.

[Severity: Medium]
Should the 652 MHz vs 1.3 GHz selection account for channel count ch as
well as sample rate r?

fsl_xcvr_earc_channels allows 1, 2, 8, 16, and 32 channels, and the eARC
wire symbol rate scales with r * ch.  Checking only r =3D=3D 32000 forces
multi-channel 32 kHz streams (for example 8- or 32-channel LPCM, which
match 2-channel 128 kHz or 512 kHz wire rates) down to 652 MHz, halving
the CDR oversampling ratio.

Conversely, 1-channel 44.1/48/64 kHz streams run at or below the
2-channel 32 kHz wire rate yet remain at 1.3 GHz.  Basing the threshold
on r * ch would match the actual wire bitrate.

[Severity: Medium]
Is it safe to reprogram the eARC RX PLL here on a repeated prepare()
while RX_CMDC_RESET is already clear?

CMDC_RESET is only re-asserted in fsl_xcvr_shutdown(), not on trigger
stop.  On XRUN recovery or a repeated prepare(), fsl_xcvr_en_phy_pll()
writes FSL_XCVR_PLL_CTRL0 (clearing PWP and CM1_EN), cutting the PLL
clock for at least 125 us while the eARC RX state machine is active.

In addition, M0+ is already out of reset and fsl_xcvr_ai_write() uses a
non-atomic 4-register sequence on FSL_XCVR_PHY_AI_CTRL with no host/M0+
arbitration, so concurrent M0+ AI accesses can corrupt the handshake or
cause AI timeouts.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214081435.2822=
997-1-shengjiu.wang@oss.nxp.com?part=3D1
