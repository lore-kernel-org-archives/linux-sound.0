Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797018635;
	b=bq1qyDB4u8WhoEN4s08lwS2ylRhmt9MGFs1Zi4N/eelgLCKGOHl6JNfOxeNGckPvdFfL
	 XblxKWHF8OMPO/zBuAitr70HUakM2HIzTQbHYac2favNPIOwKhMc+hgdTLnBM32XTwwHV
	 tBRSlVCr0ygtrY+pumv/4F2u2SC1qCbl5mQufAgvnqVmEO0VmcPhwGELY4zmoEn1eOcPj
	 q6qB65OtkKbUPrccnMiSVynPB/WZwsBgxJO+kpSUfM/VSM0Xsm2G0Tuq3uMcHz4Cmwdex
	 5eN+tmhwVDW2N19TNsl+xa/ZdHhgDVZFRhiW4qAAvWcyRyHN9FaeF6crdhu3fhUHoPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797018635;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=XaMhsJAUTN4om7OZsNr9hOH2mL5VytcPkKBpn5X4Mkk=;
	b=xONWtfES9/yv1unnMUFZmSOZuiDxf5G5u9m4BCp0jAjcwtdexPsu8vTgfV3k5IF3tq7E
	 65dxrupLT51y04eRRLeX6vGDOvRr2uO/ApAZ5A+uao8f0zG62pvWDkUvy/ffnCfJ0Xw6t
	 GezeXQZL7tQyf+/wkll6Gy7XRpJTG3P+DKvXPY217VeqcRfZZRSN6oGZG5s2JQlay73vD
	 oD8NCdbgApVVVGKqEDbr38qguj7tufk0YaaUvZjRI9dRfrGpX3hatDwyQfQFew/1lCaaL
	 xIQMTdDSLhLqZ4LPek1NnMO/Imf6WJfcLg/QNtRoXCC6Spbf/SUZ7EUdzoMEvDaV2LA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b="OgFfr/Dv";
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.12
Received: from sender6-op-o12.zoho.com (sender6-op-o12.zoho.com [165.173.180.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17F5E606A31A
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 19:50:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17F5E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=OgFfr/Dv
ARC-Seal: i=1; a=rsa-sha256; t=1797018588; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=anWscsSawJtruuYCChuHw2mG7Z/jESzakPl2m8foF+ZyY05qZG2C98jIaE0a9/B5LMa+gs3esZfZuix4/QsPrvYJqP4aQYaF3SdUp5wWB90xamco4Zi1h6P/CXbArQB1p1NDjVrp1yLv5UKi8bX1j4cvJNrax8aQ+qGVHwoasbc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797018588; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=XaMhsJAUTN4om7OZsNr9hOH2mL5VytcPkKBpn5X4Mkk=; 
	b=Z+bxzbICke1ec5gxGYupRKezWXYAIt9U8/Kh4QY/IHihtS21hKc8QowH0Fb9oi+wVt4sJOC8JX3/1ydFQacCQwmBAuajwVCB0CxfaeIGCx+SblkazCiANzll502BPmxFwWa5QSFqfjIw2XyngOzsvdI61QXrt7AoSvbzzHhuxac=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=nicolas.frattaroli@collabora.com;
	dmarc=pass header.from=<nicolas.frattaroli@collabora.com>
DKIM-Signature: a=rsa-sha256; b=OgFfr/DvVoJW52nziGRH1BhNCfMuLOFnJ1oGq9u6734jk62GUK83nchrh2pdm7W0vrhhCDNaFkk0SC7yeNRllHdlR5o+OVcX3Nmy46/rl88ojx34LnrMi7QOtstTwKeQhRUnCodKajROBhzC05WWN07vfstMJcuBrfJEavOOO7k=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=XaMhsJAUTN4om7OZsNr9hOH2mL5VytcPkKBpn5X4Mkk=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797018585569206.49772011545213;
	Fri, 11 Dec 2026 11:49:45 -0800 (PST)
From: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
To: Bui Duc Phuc <phucduc.bui@gmail.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
 Heiko Stuebner <heiko@sntech.de>, Pei Xiao <xiaopei01@kylinos.cn>,
 Sugar Zhang <sugar.zhang@rock-chips.com>, arina.kharlamova@mbzuai.ac.ae,
 linux-rockchip@lists.infradead.org, linux-sound@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org
Subject:
 Re: [PATCH] ASoC: rockchip: rockchip_sai: Fix hclk and runtime PM handling in
 probe
Date: Fri, 11 Dec 2026 20:49:40 +0100
Message-ID: <y6UYhxmQSrO71uD87sbBfg@collabora.com>
In-Reply-To:
 <CAABR9nFzOmWEd=S5Gks_NgRFMETNsC1bBSckUYnbCBwSohyq2w@mail.gmail.com>
References:
 <20261201-s2p-d08-v1-1-e6905d3dc4e7@mbzuai.ac.ae>
 <CAABR9nE+YSjdWG4nLiGmZz-wtHhpE-cO4_4VrR3CL17v+hTKgg@mail.gmail.com>
 <CAABR9nFzOmWEd=S5Gks_NgRFMETNsC1bBSckUYnbCBwSohyq2w@mail.gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"

On Friday, 11 December 2026 13:46:56 Central European Standard Time Bui Duc Phuc wrote:
> Hi all,
> 
> >
> > As this is untested and changes more behaviour than Arina's patch,
> > I'd suggest taking hers as the fix for stable. Once the board arrives,
> > I'll test her patch first and then send this as a proper patch on top.
> >
> 
> I received the ArmSoM Sige5 board two days ago. After setting up the
> testing environment,
> I tested the patch on the board running Linux 7.4-rc6.
> 
> [... snip ...]

Thanks for the extensive testing!

> One limitation is that I could not build the kernel with CONFIG_PM=n,
> so I was unable to test this configuration.

What's blocking the CONFIG_PM=n build? If it's something common to all
of Rockchip, then I can at least stop worrying about CONFIG_PM=n even
needing to be considered in drivers. :) I've wondered before whether
anyone actually uses CONFIG_PM=n on real hardware.

Kind regards,
Nicolas Frattaroli

> 
> Tested-by: bui duc phuc <phucduc.bui@gmail.com>
> 
> Best regards,
> Phuc
> 




