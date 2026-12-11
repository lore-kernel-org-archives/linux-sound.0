Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004871;
	b=HJXnrjQ8jj7FTq73QIAbt5lHycG2hFJV5Rh+dZRdRNT71Mfzu3QX3NMPr3LtbhYpycrB
	 ByMkJWsBIwVqrNQSVc6e9N0equboWVDp3AHPgAPi61CizG5m3M3pEssti82YyjzOf6Gzx
	 HLZ0Oe6+7Y8SsOuB8tHrCCfGlLvsvH/aDVocc/8eBj1Cvi0uTuu1pTDTKsQKOCZXFTeYA
	 FBVHVcmxfgY2jWUDtXvjjnsy3MsPtqtGUCH4VNBIvm+6+u5SrUBF/XDUFrx2jfB+yJoW2
	 vs75EvG9FPu/YHF1YQ89EXPr4honPNHTRkI6tQLtXeQBWxI8BWFCoPprzTLKW1yT47g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004871;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Eyo2Su1cq+V5Y0IcvQZyxYtZBU/uca+V9oMf5IqqTBc=;
	b=3DJnbXIjxiA8Qr25KRXKXKjR3wSlrUix/T9CzYTAAX1r5kY6y7J4s05T/TOSUzfvocry
	 FsHbAOLQvPT1iYvSru6pa33XNc69uy2SYx+NC3hL+oQLmoec9OXNMqR5FnHyeNhy2n9nW
	 to0mx6JkKcAoL+abOwL6rEUtpo72rwJQDwpVRQLnmhCvS62tR1bg2wGH/SwUutdz+nQXU
	 KSfx7x8C2WB3ubwx/dta+/XJR5EinptOM6X5890gMgUEYjIcHxwgspbebtKYRaqCbrU+a
	 RhkfqA4Y6JZ8reFrMQTa1g4/0ZL4vdM+ukmgPn2V/zVc1AJQ1yZB5qsD36fgqSN3EyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LpqDeBrR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6926B606A31A
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 16:01:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LpqDeBrR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 300D41F01563;
	Fri, 11 Dec 2026 16:01:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797004871;
	bh=Eyo2Su1cq+V5Y0IcvQZyxYtZBU/uca+V9oMf5IqqTBc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=LpqDeBrRqTe7qdW8NVAPLCP1sGqD4agzO9EBNgEP9ejgC2aOea/yDwzLwNo5Lifpn
	 Mzt+U8xY9DxzmQC4q3gD9e3S3qWLeIHgTvDur3LE1o0iwfsH9rahvO+HGga2aLc//B
	 k+eM3Z2hSzTwr7sYLOPlt4YS3uQXMT5U3U2IFa56UJSOiaGtBOUv2KF8snDJWF9rkv
	 OO3PEqr0xO4ThVUwURbb/5WfdtUtV5pNj7w/CgX/qwHemrFPoIswXUfQJzDK85nLDl
	 3xHVPOUNNr0ZHeDDEEcODt6VS5eaWsDDCW/w8k6nI6gTwKkNKHM5DSuIHW/jVVljeW
	 hq/lt7Fbk0vKw==
Message-ID: <sashiko-outbox-263897@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: amd: yc: add HP Victus 15-fb3xxx quirk
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ricardo Castro" <ricardo.castro@zoysoftware.com>, linux-sound@vger.kernel.org
In-Reply-To: <20261211154533.208852-1-ricardo.castro@zoysoftware.com>
References: <20261211154533.208852-1-ricardo.castro@zoysoftware.com>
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
Date: Fri, 11 Dec 2026 16:01:10 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] ASoC: amd: PCI probe race between snd_acp6x_probe() and
  snd_acp63_probe()
- [High] ASoC: amd: pci-ps does not yield ACP rev 0x63 to
  snd_acp6x_probe()
- [Medium] ASoC: amd: yc: missing ACP_ZSC_DSP_CTRL programming for ACP
  6.3 D0/D3
- [Medium] ASoC: amd: yc: routing ACP 6.3 to yc breaks platform
  separation and ps stack
--

commit edf5cb55cf8ae6f4d519c14d7cde6418c67fde93
Author: Ricardo Castro <ricardo.castro@zoysoftware.com>

ASoC: amd: yc: add HP Victus 15-fb3xxx quirk

This commit adds a DMI override in pci-acp6x.c so the Yellow Carp PCI
driver binds to ACP revision 0x63 on the HP Victus 15-fb3xxx, and adds
the machine to the Yellow Carp machine driver quirk table.

> diff --git a/sound/soc/amd/yc/pci-acp6x.c b/sound/soc/amd/yc/pci-acp6x.c
> index baf2baeb99524..b7a9041742239 100644
> --- a/sound/soc/amd/yc/pci-acp6x.c
> +++ b/sound/soc/amd/yc/pci-acp6x.c

[ ... ]

> @@ -141,6 +142,26 @@ static irqreturn_t acp6x_irq_handler(int irq, void *=
dev_id)
>  	return IRQ_NONE;
>  }
> =20
> +/*
> + * ACP rev 0x63 (Phoenix) machines are normally served by the Pink Sardi=
ne
> + * stack (snd_pci_ps + snd_soc_ps_mach). On HP Victus 15-fb3xxx that sta=
ck
> + * registers the DMIC PCM but captures invalid, non-audio data, while the
> + * legacy Yellow Carp PDM path captures valid audio. The machine firmware
> + * enables the DMIC (_WOV returns 1 under the ACP ACPI node). Take over =
the
> + * device only on the systems listed below; the WOV/PDM register block is
> + * identical between ACP 6.2 and 6.3 (acp6x_chip_offset_byte.h vs
> + * include/sound/acp63_chip_offset_byte.h, offsets 0x2C04 through 0x2C60=
).
> + */
> +static const struct dmi_system_id acp63_pdm_override_table[] =3D {
> +	{
> +		.matches =3D {
> +			DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
> +			DMI_MATCH(DMI_PRODUCT_NAME, "Victus by HP Gaming Laptop 15-fb3xxx"),
> +		},
> +	},
> +	{}
> +};

[Severity: High]
Does keeping acp63_pdm_override_table local to pci-acp6x.c leave
snd-pci-ps claiming PCI revision 0x63 first?

Both snd_acp6x_ids[] and snd_acp63_ids[] in sound/soc/amd/ps/pci-ps.c
export the same PCI modalias for 1022:15e2, and snd_acp63_probe() still
unconditionally accepts ACP63_PCI_REV (0x63).  When both drivers are built
as modules, snd-pci-ps can bind the device first and prevent
snd_acp6x_probe() from running unless snd-pci-ps rejects the overridden
board or the selection is coordinated through sound/soc/amd/acp-config.c.

Matching DMI_BOARD_NAME "8DD0" rather than DMI_PRODUCT_NAME alone would
also avoid matching unrelated 15-fb3xxx board variants.

[ ... ]

> @@ -165,6 +186,12 @@ static int snd_acp6x_probe(struct pci_dev *pci,
>  	case 0x6f:
>  	case 0x62: /* RPL */
>  		break;
> +	case 0x63:
> +		if (!dmi_first_match(acp63_pdm_override_table)) {
> +			dev_dbg(&pci->dev, "acp6x rev 0x63 not overridden\n");
> +			return -ENODEV;
> +		}
> +		break;
>  	default:
>  		dev_dbg(&pci->dev, "acp6x pci device not found\n");
>  		return -ENODEV;

[Severity: High]
Can snd_acp6x_probe() and snd_acp63_probe() race to bind the same ACP
0x63 PCI device on HP Victus 15-fb3xxx?

snd_amd_acp_find_config() returns 0 for this board, so both drivers pass
their config check and accept revision 0x63.  On modular kernels where
both drivers load in arbitrary order (or if CONFIG_SND_SOC_AMD_PS=3Dy and
CONFIG_SND_SOC_AMD_ACP6x=3Dm), snd_acp63_probe() wins the bind and leaves
the broken Pink Sardine stack attached without manual blacklisting.

[Severity: Medium]
Does routing revision 0x63 through pci-acp6x.c drop the ACP_ZSC_DSP_CTRL
programming needed for ACP 6.3 D0 and D3 transitions?

Commit 25cd677636d3 ("ASoC: amd: ps: add ZSC control register programming
sequence") clears ACP_ZSC_DSP_CTRL in acp63_init() on D0 entry and sets it
to 1 in acp63_deinit() on D3 entry so ACP 6.3 can enter its low-power
state.  acp6x_init() and acp6x_deinit() never touch ACP_ZSC_DSP_CTRL,
which can increase idle and suspend power consumption on this laptop.

[Severity: Medium]
Should this be fixed in sound/soc/amd/ps rather than reintroducing
revision 0x63 into the Yellow Carp driver?

Commit 37bee1855d0e ("ASoC: amd: yc: Revert "add new YC platform variant
(0x63) support"") explicitly removed case 0x63 from snd_acp6x_probe()
because revision 0x63 belongs to Pink Sardine.  The main PDM-related
difference between the two drivers is that acp6x_init() writes 0x03 to
ACP_CLKMUX_SEL while acp63_init() stopped doing so in commit a4d432e9132c
("ASoC: amd: ps: update the acp clock source.").

Diverting the device to pci-acp6x.c also drops ACP 6.3 wakeup enablement,
ACP_ERROR_IRQ setup, and ACPI DMIC probing, fails when
CONFIG_SND_SOC_AMD_ACP6x is disabled, and changes the ALSA card name from
acp63 to acp6x for userspace UCM matching.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211154533.2088=
52-1-ricardo.castro@zoysoftware.com?part=3D1
