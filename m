Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797051657;
	b=oQ573iXCCj9vRDR0Q5pM6WilJp8Ef3Y98O2sfudIddE8Vz68xGXmm5ltr6wHLuQ/tkMH
	 2CBwufstvkvwcjigDqz6txonUQfmDdFhKlPKjSILSSKX1VoFZ5Dt1UG5kGYUzh4unv5RU
	 lV5/TSIGSL6RRqcDG0t4G71D30wpVLZmoPOlu5BgZ6sg7VfVnlNeyfhaDDhHX9n+HjSjE
	 m1dIPl/qTvyZbbzC4TprsfiDhn/fKBnjAEbTMi5qUwy07/HiBLgR13+iwhCUTLCCx6NY3
	 b2/XKgBdusJwRYNwuJEusQxIxHcsH1RzbYAoZUElIeCCOMHN6xMTk56s4rlIw3lUnnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797051657;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=s4Kox/af+niLl3tSQk35SGed8IiM60oX8ajG5WvOpG8=;
	b=aBeubyE+ORFCxVGXGX/u26ugxEHXUhaX8BzSgdvej9mRgXlx05H6WohOsLclHbI9CA6T
	 u4fXrQqwKh1q0ly/rM9dEGdOzx/IaPu0qof4idrkgm3geNoKCRfe7wRGH90RGgW0tFvTZ
	 bJ6PL27X2kUkC8nDBGuLcy6gcAvEGDSSi9DbB5vldYSlImbfPkGAjvLULIXLqIAuFVaZJ
	 yFmyw0Xc9exv0NSQ5ongknp8X5qTLAMMUxAW0r9QFba0mnqtfLHs6+KKLV8024UcMch5s
	 6T0fJcec/VN+aCTMKCXoRvBibgV7/rf9P90JA3SPFIRP9V+iQnjKlMOijyA7WfPo6sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ca7t/jCX";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BF36606A31A
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 05:00:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ca7t/jCX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 247781F01562;
	Sat, 12 Dec 2026 05:00:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797051657;
	bh=s4Kox/af+niLl3tSQk35SGed8IiM60oX8ajG5WvOpG8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ca7t/jCX8iXnrkEUvG97JIfzLeXcIWzlB54DmX6OcKW2wPEVoN+b78CGpu1TLBphq
	 nox9Fvql5Wr8tc+jB8cShA/o9kTAUeO2c+AmcWvrN7jH3L4CYHE+qkVcb+XX7TT3Yi
	 ex9MJhxSDbqvAEcdkrdVoeK5sr9XT+HUx9lpelasseobf8neT826+4J0UWUwaQxlY7
	 6mPY0pOcy9InJ1rX0/57RYkC9+59JSs9BdwG5mUGi7ODP+Q+oylkceUWYBty6p6j+Y
	 m1Zqqcz55B7WJccXaS/ZAHdi/q+p5yj9zmmGGKaj6XWqa4R8AtIbGRLMkkGoifl+Ol
	 0nqzo0WxM6Neg==
Message-ID: <sashiko-outbox-265045@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: codecs: wcd-common: skip the IRQ status read
 without a regmap
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yan Junzhe" <yan_kernel@163.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261212-wcd938x-rx-irq-followup-v1-1-11f5c9ed3365@163.com>
References: <20261212-wcd938x-rx-irq-followup-v1-1-11f5c9ed3365@163.com>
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
Date: Sat, 12 Dec 2026 05:00:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: wcd-common: wcd_interrupt_callback() skips status
  recheck on RX
--

commit 53ccefec50f141d31869eb2be3b54cfa39b7ec03
Author: Yan Junzhe <yan_kernel@163.com>

ASoC: codecs: wcd-common: skip the IRQ status read without a regmap

This commit returns IRQ_HANDLED after a single handle_nested_irq() call in
wcd_interrupt_callback() when the SoundWire slave has no regmap, avoiding
a NULL regmap_read() on the RX slave instance.

> diff --git a/sound/soc/codecs/wcd-common.c b/sound/soc/codecs/wcd-common.c
> index 7c2d96ace030f..5f99ba6ae499b 100644
> --- a/sound/soc/codecs/wcd-common.c
> +++ b/sound/soc/codecs/wcd-common.c
> @@ -134,6 +134,15 @@ int wcd_interrupt_callback(struct sdw_slave *slave, =
struct irq_domain *slave_irq
>  	/* A failed read or a stuck status must not hold sdw_dev_lock forever. =
*/
>  	for (i =3D 0; i < WCD_IRQ_MAX_RETRIES; i++) {
>  		handle_nested_irq(irq_find_mapping(slave_irq, 0));
> +
> +		/*
> +		 * The RX slave shares these ops but has no regmap; the status
> +		 * registers live behind the TX instance and the nested handler
> +		 * has already serviced and cleared the interrupt.
> +		 */
> +		if (!regmap)
> +			return IRQ_HANDLED;

[Severity: Medium]
Can returning early here drop edge-triggered codec interrupts on the RX
slave?

regmap_irq_thread() reads the status registers only once before invoking
child handlers and does not re-read them afterward.  Handlers such as
wcd_mbhc_adc_hs_rem_irq() sleep for up to 100 ms, leaving a window for
another edge-triggered interrupt to latch.

Once wcd_interrupt_callback() returns, sdw_handle_slave_alerts() clears
SDW_SCP_INT1_IMPL_DEF in SDW_SCP_INT1, which can leave those newly
latched interrupts unserviced.

If pm_runtime_get_sync() or read_irq_data() fails inside
regmap_irq_thread(), returning IRQ_HANDLED also silently masks that
failure.

Could wcd_interrupt_callback() recheck the status registers through the
codec's TX regmap instead, or avoid enabling SDW_SCP_INT1_IMPL_DEF on
the RX slave if it is not a codec interrupt source?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-wcd938x-rx=
-irq-followup-v1-1-11f5c9ed3365@163.com?part=3D1
