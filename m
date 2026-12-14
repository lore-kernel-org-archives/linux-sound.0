Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797247660;
	b=NIiwwYfhLRmjBeSsGgiiV4wXXeiUVyCFJ3isdpBinWEg2X446/NprgxXYfvnNK192Qma
	 cHkE1Abe6Dd010s46tz9dVmEXsfSGTch90Kd6m8SbpkHpio0oErXIHjRWgX7IJ3v8YIft
	 VdEsloqd02UI74YXKGEEjIKyy5cT6FAFvoG6+nun9m7plqpNU1hriKbhJ4XcANaxfhZdE
	 l6Y+BdPcpx7ds63xPENDCj8Jp+3mb8UjZH4323GN8hZ7QyOBJkhNIgKt1h03HxitiYCln
	 3pwvlZ0XNJmJlqsfggKv/20F0QMHGrUqYcGVBX6NoVsutdRKzntA566L7DLpWYMsSxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=n+WTYWDfDQXzCbf1NidE02kWLDp3YshqN0xWu5Yo6Es=;
	b=OrUB2POhTNAZna97duaQXULde0gvAVC580aHI+e7/7njPoz4NoI/TVTr25hZk0kzn+0i
	 uPEfvhRtgH3QoCMPJNlLiKmAmR8Z57/LIT3XUCHqzT6OUzc/iT1Cttmsu2BmGmoBb5Z0o
	 KXHk+u2aNt/mmPnNUxO1XzBHY/xL+6vIrzxITYohfNPY4gScqOI6dDa6y7Jp1Qy7mQj/A
	 hojCwCELnYp9gIAs4/3LpvoMhH+JeePUk601XjJ+Gl7HAXf8n/nBpKsOFnQ2O6PRd+JqI
	 HKk++oEBsJ8C3DCCKI5Y92z/e1wZ2I0meYa2aF/y05QsPLJ4FVDnpZWdNND+zce0jSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wXfyZe5I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1A5D606A327
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 11:27:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1A5D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wXfyZe5I
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b09a83d12aso1853861a91.2
        for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 03:27:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797247659; cv=none;
        d=google.com; s=arc-20260327;
        b=sdaSe2nIKMWlpapLTMVYfHUnN76w7Xc7mFbx1XfHsjP/LBf7XfV4/gvkvhBp/SibDr
         QgQphGgoGTPkuh3fvPM1jfOXClxa2nSvtTnd6fcLopHwJZ0DL6I6uj3YyEvCoHeIQVAI
         WVIgkM/z5npzBsBeBrFnhlUxVsAUxGBwmO4M0p9FbrhJewaQlPTsJ4YPa4R5YlvB2cKb
         lb4cbWiWVcgL1C2wZ8u/xrmmpgGBEw8x6KhSM5IhpZ90bWBCysiKpGhrtArt+ICxTzdX
         MmebZaXkGpuMZpvfKKA5eUZz87ljlFy17Z1OEqm4JPayEMGYvtoKlDtkmO81vJ0UJ0kO
         q6tA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=n+WTYWDfDQXzCbf1NidE02kWLDp3YshqN0xWu5Yo6Es=;
        fh=32rKzsXn2gjwSly9F6nwCeDoG18OHGXQCupED9r04HA=;
        b=OXbuuNZm5hJMT1O43R9KpHGrSC0E/jj8u6vQI8dEpcnEjm8dgiSoRvxPGEaINkqmCl
         VM8Kr+9D/XgxELEogf+KTusUNGi027xyqCXXgpqF4EYmlFCb3lUJICN8X2uqAPXGiRVV
         8+8EHAkTUJncloEZrurvmaGhJtu7db27LnkHF8p5Bk8SESbhWB7LwpapgnHeuPraBflY
         9LGzS6bBy0mPxBLve6Wcj54SbOcnAyHsFNG0yWEyBQChUkTDadEzMDid5wOZoq9vWN91
         w9imaTdHBFTICwDKTD5MoGrxeMgLK+r+maAJjyJlpszXaDXlzErXCIixML9ktxkASHWL
         raWg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797247659; x=1797852459; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n+WTYWDfDQXzCbf1NidE02kWLDp3YshqN0xWu5Yo6Es=;
        b=wXfyZe5IjZYSuYgbZtvQmbWDpQHeDpRtZK2PEMc0reulZZcNhbhzVzSePPHTxRERXl
         q7qJAoMIoitvWEYUI7EeOZj6PbnXZWL8FRtg06hFYsBFSDki2hAWDQ60qTCoP0hsphLU
         gvrBfK7faCvfGUAgdQC9D9CtRmWE2InsYa0lsNe0/5SvpT0A8RtDu/0thK5I1CjcwOIf
         +1EEdZ+QuEWcJoaHxKo9iSLJlQbCcC3Ur6z5S2Wk7cAkey/PaG+IeMNAtkZgOvmnuwPI
         qKgn64q9brxR28hR+54vNlrSIWz8leJjOwF/bVTePqnZtY5Sl56UkrpY2hqxqQXox69k
         Xp4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247659; x=1797852459;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=n+WTYWDfDQXzCbf1NidE02kWLDp3YshqN0xWu5Yo6Es=;
        b=OmQzU3+Vbg1LR9WM0WoP1NEQwcNSRCpOTCsEQ+8OI94XuoVsVCofs8lRsoU0Vk3raY
         CTEhmpELXJRfzlOe0SV+W2incT88SgFmMxmG5VFXpptP1SwGKunuA4xXXboRrc+eY7KN
         bJU6tL2VUpZemyyqIA+MB5BeaYZfT+4/K0xG3N86+qKJY1NfpredYUXYBCbVcnrz2c6j
         OBXoYp5FMeG7pzlzqTgSC9CkFCIeKyySZ33wTxnWCxye7iQd74S3kEDRinES4HhBGNEN
         z2ncFGI6F4RTZs7OizCLiSLehI4uXTZzUoIV1zrZRQ4Oj1QvVA/dOfLi8ZXPeKgv8CLp
         KoTw==
X-Forwarded-Encrypted: i=1; AL+hErHQlcPPK2+6PPT5kcr5ASAcyY8yI6hu01WnflnPWgGRY1MWyW8Saa7VMgZK5Pck9onvdgpaZlQWPzLPoA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGrxZ8DT/9PBwlA9ma8juFGEyVVfm1R5bthMC+wt2TPSF5sqKmb
	wjLq17s0IDNelReYdxsTCmJ52gDL/RTCjiyiIURTYgoazZ3Ipypo/dmj92X+lABYymknA9ywsja
	MUGiW4/+V9KmRV9krcF/uz/5k+YyBFgI=
X-Gm-Gg: AZFdTZe4wL1kfJ1FLE3dVcUMXaVCC53m+828/POnZeFlGaTeilZg10H20OR2604Ym9a
	yt9v8WAsDaJqC5B/YQToCbXwwNAv9Jv1H8iH18Vn9ycFO5BlJezjBGZr0EGsK3JrIHXpbPg5D9G
	AQ7Wk+qXZmkHeHdQeV4rqCC3yzKD1HwTDTwyu6/vx8Bo3TUrKGXuwpaMC1YARYsOUkxQ7v+nhva
	V7GrNdB4Kojgy+Lg56wk2+5i8CbCA2lbR1wpftHFOLPa3B9bjRXXr4ApbKiFZIPCbY4wJhXSVze
	vgxA7fHSKCYzh78EtZDWx43SZR2DRdqlOjnxzz9If5gcH+tUti+AUNeY7cQXEaAnWIA2Vtf21IQ
	JiTMgpCwRKFu+oKIUcx6Dn2BKgWtzj1TOy/T0ZdFOvMWUem4LBeCGXxePjgY+22m95bd/hAU1ro
	ns4Cb2gJf5u0eLYz77vHGARjV4mZ3HFCnfSsIDC5mOEPj2XICc
X-Received: by 2002:a17:90b:5784:b0:3b5:35eb:5e98 with SMTP id
 98e67ed59e1d1-3b8e9d2fbfemr5223532a91.6.1797247659017; Mon, 14 Dec 2026
 03:27:39 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-s2p-d08-v1-1-e6905d3dc4e7@mbzuai.ac.ae>
 <CAABR9nE+YSjdWG4nLiGmZz-wtHhpE-cO4_4VrR3CL17v+hTKgg@mail.gmail.com>
 <CAABR9nFzOmWEd=S5Gks_NgRFMETNsC1bBSckUYnbCBwSohyq2w@mail.gmail.com> <y6UYhxmQSrO71uD87sbBfg@collabora.com>
In-Reply-To: <y6UYhxmQSrO71uD87sbBfg@collabora.com>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Mon, 14 Dec 2026 18:27:27 +0700
X-Gm-Features: Aa3M54qmbbm4sw4IXM_mwQ6_bKLVXvNDycTsyC0-kGZFzXi7IxXjjf35p-pbV6g
Message-ID: <CAABR9nGho4qr1_NORgqBi=ugCLeNxNGFP9H39rqOv=Dd3Egy_A@mail.gmail.com>
Subject: Re: [PATCH] ASoC: rockchip: rockchip_sai: Fix hclk and runtime PM
 handling in probe
To: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Heiko Stuebner <heiko@sntech.de>, 
	Pei Xiao <xiaopei01@kylinos.cn>, Sugar Zhang <sugar.zhang@rock-chips.com>, 
	arina.kharlamova@mbzuai.ac.ae, linux-rockchip@lists.infradead.org, 
	linux-sound@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

Hi Nicolas,

> What's blocking the CONFIG_PM=n build? If it's something common to all
> of Rockchip, then I can at least stop worrying about CONFIG_PM=n even
> needing to be considered in drivers. :)

It looks like Rockchip explicitly enforces CONFIG_PM=y at the platform level,
as established by the following commits:
- 7db7a8f5638a ("arm64: rockchip: Force CONFIG_PM on Rockchip systems")
- d1558dfd9f22 ("ARM: rockchip: Force CONFIG_PM on Rockchip systems")

I tried dropping "select PM" from ARCH_ROCKCHIP to test with CONFIG_PM=n:

diff --git a/arch/arm64/Kconfig.platforms b/arch/arm64/Kconfig.platforms
index c52dc955df5f..a9407e1e98a0 100644
--- a/arch/arm64/Kconfig.platforms
+++ b/arch/arm64/Kconfig.platforms
@@ -357,7 +357,6 @@ config ARCH_ROCKCHIP
  bool "Rockchip Platforms"
  select ARCH_HAS_RESET_CONTROLLER
  select PINCTRL
- select PM
  select ROCKCHIP_TIMER
  help

Config used:

https://gist.github.com/BuiDucPhuc/e8a9d870d78f417d6f53ae8de6b2890a#file-config

However, booting with CONFIG_PM=n initially triggered a kernel panic:
Boot panic log:

https://gist.github.com/BuiDucPhuc/e8a9d870d78f417d6f53ae8de6b2890a#file-kernel-panic-with-config-pm-n

To work around that boot panic and continue testing CONFIG_PM=n, I
disabled the &gpu node in the device tree:

--- a/arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dts
@@ -300,7 +300,7 @@ &eth1m0_rgmii_clk

 &gpu {
  mali-supply = <&vdd_gpu_s0>;
- status = "okay";
+ status = "disabled";
 };

With &gpu disabled, the board booted under CONFIG_PM=n and I was able to
reproduce the unbind/bind issue, matching what I pointed out back in
June :

https://lore.kernel.org/all/CAABR9nF8GebpxX0ry-MMLCfsyPJ6EUpkEtYdASAep2jX+d5gnw@mail.gmail.com/

Unbind/bind error log:

https://gist.github.com/BuiDucPhuc/e8a9d870d78f417d6f53ae8de6b2890a#file-ubind-bind-with-config-pm-n


>I've wondered before whether
> anyone actually uses CONFIG_PM=n on real hardware.
>

I think this hard dependency on CONFIG_PM=y is specific to Rockchip's
platform/power-domain design, whereas other platforms or SoC vendors
might still run or maintain CONFIG_PM=n configurations.

Best regards,
Phuc
