Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796322641;
	b=QjuKc/CVTRrlghNexP2qutoI5xmID9ojDPX3Pb0EobNVofVbZV5Hascxj/+KL5DYQ02e
	 k93S6ABw8nrBj4iLiyr8PfB/CA58IlLsAN/jy5u77W2u9lPCTlvn2eVfzxBg23GhpVaSt
	 9Kuq7O10KS8I9N2p61M1dE6nKm7R5dI3PgZcz9jlZUWrZCvOC/zroc1mn7uZlPt9+KC4B
	 AMrUQBqh//W8sZp9yebCEKqdYUe55JZUSY7KWehoXOyFODkgM2G/ATszlbjQpXDHRP+RN
	 8nt/Y4h+luNj4QfEVlDDUM2yXobX4U9se3pqE59tFzigTTv+r8MKGq0q4yPWZ9bCBgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322641;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:In-Reply-To:
	 References:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=MHtyLjgJ150ZjSF/ds3rBAquAr2GpGsFkp5vTki9mPI=;
	b=sioNptGMAgLuVUar33YulmA8Yqain8MujiAkjH3kHdiJNeoq+231vyEnilWs6iJOd4px
	 b0F3I/5rtfJLlyCz7daz5bvPcrTy+noNLIOhwlCvaGSbVKNLHFIqB0LdR0gmEimUunWWJ
	 yRuJQLi4QYp62GUCMh0o+hDlNYDVQ5abOTe4RntvgVHvjnrD2j2Xkt8lDA+pctV85k+rH
	 Hj4td+bQNP66qH/ERXKX83bxRNCfk7ksetNYyFwHP7G6+e+2Jh51bx46N6s8DYNX/vPFu
	 8Ko2ExoSnnmq/4xgQfzLPR3PvMWSwKcRYDT8SZppbSpykFoYcyc/esNSyQ8pUlJBkOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s0cNYpBc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6DCA606A334
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 18:30:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6DCA606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s0cNYpBc
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-67dae7d3f7dso96386d50.2
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 10:30:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796322640; cv=none;
        d=google.com; s=arc-20260327;
        b=hYIyYFqqOVT+JYEIY+7Sb/UAyjmoyeCmy9KlNau12jjBVJ3ozbWYyoVLBYvJPslSIh
         Yg4maEskXeGrc0VPsOAsd5moJaAga7gcfxoKumkypOQdrHoov48W1TqEWlkSS2mFXNSX
         w2KEUl4qdpekxMgSmXG2Meu4L6FMoGPnj//M9FBcB5kbUwqv08HL+++EUr8k6656/Maq
         NdQjJvXDWnF+tjI6DZ8wqL4yNO3vr1oE8m+bQlUdZPPyva1wW/8pls1uCsH6ckRCWN9g
         3NcDoFN1g4drqlVQF7g5YHD0KQeRvU97maKNX5HRUN090LNgcjJy2l0LwMZrQ4AZCo3W
         C8AQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=MHtyLjgJ150ZjSF/ds3rBAquAr2GpGsFkp5vTki9mPI=;
        fh=F9yxh7akCzdkImB/PIFpFwfTpoaHLf8G4X6tB+7l+go=;
        b=lU3WkcNobL0I/GzpFapUUKcdqJ1sr8HChkTXke3LhoCzBxVr/Id1aASfI3WdaBWi4u
         IOIOz1b4aZh5TnN60JBrqx1eElStVyi5b0tCmR08EoCuqtpPH63srIzY8up3rUhYuf1D
         Q6Mswf0sRDpDK/5ycbKvGNglBdsXd0lSceLBp5ZpbPF04IVUtEZwHksnC619+J5r/pXy
         zGxET5gIDuhRKIzvBDV/oYWO0K9/LGOSD2+K3TRg6ZVFKK5PYVIN/Ylont8xsgi12jRX
         Yi+sUFqAhhESMh86GNPqda2uElK4Pa1mjZkLqdI2i6Kf+ZqP/JdDDDcZ+6GiR3rfsvgF
         O3sA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796322640; x=1796927440; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MHtyLjgJ150ZjSF/ds3rBAquAr2GpGsFkp5vTki9mPI=;
        b=s0cNYpBc4Fd/7qJqHP0qWXFoJu/0/lWZFF8yN/Kk2qByc/H3fxIr+tL8CuaRli3d/9
         NwpctCHGKfE8sapKotypezwp3YeXa6BvmUfL/U+k5FToWpgh2VtYyOKM3Fet4aVoKewV
         nwprrurAE1OGvoZcWX0CDgIi8XQKcszjVzw1dd3gL8CYISjKiabM2yoHTzzkxgdgjnpe
         lvPRSykY+JK+Fc+8db+AhMFGPG+m4PTGcHg76STyR8RUM8VYhUSuzx8NatDB1hCbmyll
         3ypsLspRKQXTn2B0OmKxpvunDOyMHKNAjR2bBZRXMx0dK+FKkg6QQSKWtqSeEqzMdBkN
         SJWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322640; x=1796927440;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MHtyLjgJ150ZjSF/ds3rBAquAr2GpGsFkp5vTki9mPI=;
        b=GVYap3O+wWLEdqNITH8lDERn57d0UqapiNLRYrEDbVBDpv54TIO1wz3slVXrhGHRBF
         eHhLv0XcDr+UQZw15mABGAnh63qowCL4aVr3bgUC1CSu07FkFupiGFHVHMNTCTdaBCk4
         seTA3L63lqEiIw6l9da8xdP92Gao387C/9aOPDjH90NsTnyDkgOELoIFUHhBondlwl7s
         ZHyX7Xdj7dLXPvQ+mm2uUFY3H1FnyjnwbLCZzae4WWQTGg88INwDGUd8miaA/OnXb2NF
         TdOLTGPjxdxrOeQMnj+HkskS9VrfBB1SebKDVgMS+bIbke8pgVxYewQUpKGJQhFzbJk5
         A+/Q==
X-Gm-Message-State: APuU4Z/Qe8nSNysxHPaAe4sQ92z4ZbEXHFnXB8oO0Ch0lyvVW5yCEaV6
	OtM7wEL4AqOMS6hqCaMPtkc0/1MgwySFkSxXYAhi4F+DLIK+oVgYZQ/7A6uQXvi+Ti96y6d8pzJ
	cXsZtiSroCg6RZyqQiK2ho1tyGTvNz51Zgq4RVe/uXw==
X-Gm-Gg: AZFdTZcvxO957Fz44Uf5lNv9zO2JQwLNe8me8QkiIKZNDXi13cGbkgdj5jBS458VtSw
	VvtkhBP9qaB6hQNMjzvp84mlGpfx98s8KSAD0/8cTKZ9qvyjYOcNCyL7l45uMxp8dRRWrxRlFxm
	gMSbSMpXtBNWan2E5Ug3zj2nhTJ6jneMirlV2JDoIxYAhInkR0uTZi4gkwVzGjXWM/YzatwoJ8O
	X9f97d+NhlfoFzGtA7UbVkgjtHicmAPJyIhTt8+IHd1Qo0kE5BdSvXxLzbvVQIdezvQpnmSoDTe
	UpLrDhJvUg4e560qI3lhAYreRTIHQ9KUGfQA8gSuq1sVeeos12qQ3r3Rn11iUIG3CW8HTn01QUi
	KTm52vNbXZSIr/xp7R94qW0F9rjAPXb0n4Q==
X-Received: by 2002:a05:690e:400f:b0:67d:b7ed:26c8 with SMTP id
 956f58d0204a3-67df42b5a37mr18589000d50.8.1796322639778; Thu, 03 Dec 2026
 10:30:39 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 3 Dec 2026 10:30:39 -0800
From: MuXian Chen <a18165943161@gmail.com>
In-Reply-To: <CA+gYdc15PVpj_DvmnN+mEutMj=k4QXUwRZbOpk4=ioh-tdPi0A@mail.gmail.com>
References: <CA+gYdc15PVpj_DvmnN+mEutMj=k4QXUwRZbOpk4=ioh-tdPi0A@mail.gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 3 Dec 2026 10:30:39 -0800
X-Gm-Features: Aa3M54rL-Whh-uqZVt0cHouv6SdZ3JBMbbC1b8xA7rp8Lsj2iojs2CXfIhE2etA
Message-ID: <CA+gYdc3iO+NfCnWHKn3RZwREfMd5C7E9DqTgLWhkHgJokoWt9w@mail.gmail.com>
Subject: [PATCH v4 4/5] ASoC: amd: yc: refuse the ACP function when no DMIC is wired
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Mario Limonciello <superm1@kernel.org>
Content-Type: text/plain; charset="UTF-8"

An ACP6x function is present on every Yellow Carp platform, including
boards where nothing is wired behind it: no DMIC array, no I2S codec
and no SoundWire peripheral.  Firmware does not say so.  The ACPI node
carries no consumer description, and the _WOV method on some boards is
a template that unconditionally returns 1, so the driver cannot tell
"present" from "used".

Binding the function on such a board has no upside and a real cost: the
probe path runs acp6x_init() and the runtime suspend path then gates the
audio clock (ACP_CLKMUX_SEL = 0) in acp6x_deinit().  The ACP block
shares that clock domain with the HDA controller on the same PCI
segment, and HDA can end up with

  snd_hda_intel 0000:06:00.6: CORB reset timeout#2, CORBRP = 65535

sometimes without recovering.  This is the regression analysed in the
work item below.

Refuse the device instead, so that nothing is enabled, mapped or
initialized and no register in the shared clock domain is written.  The
PCI core suspends the function after the failed probe, which leaves it
in the state firmware configured.  Boards in the list keep binding and
registering the DMIC card as before.

Link: https://gitlab.freedesktop.org/drm/amd/-/work_items/5529
Tested on a MECHREVO JIAOLONG (rev 0x62): two s2idle cycles, no CORB
errors, onboard HDA and playback unaffected.

Signed-off-by: MuXian Chen <a18165943161@gmail.com>
---
 sound/soc/amd/yc/pci-acp6x.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/sound/soc/amd/yc/pci-acp6x.c b/sound/soc/amd/yc/pci-acp6x.c
index c987f6c365af..5566b860ee12 100644
--- a/sound/soc/amd/yc/pci-acp6x.c
+++ b/sound/soc/amd/yc/pci-acp6x.c
@@ -175,6 +175,17 @@ static int snd_acp6x_probe(struct pci_dev *pci,
 	}
 	has_dmic = snd_acp6x_platform_has_dmic(pci);

+	if (!has_dmic) {
+		/*
+		 * Nothing consumes the ACP on this board: no DMIC array, no
+		 * I2S codec, no SoundWire peripheral.  Binding the function
+		 * would only invite acp6x_init() and the shared clock gating
+		 * in acp6x_deinit(), so decline the device instead.
+		 */
+		dev_info(&pci->dev, "no ACP consumer, not binding\n");
+		return -ENODEV;
+	}
+
 	if (pci_enable_device(pci)) {
 		dev_err(&pci->dev, "pci_enable_device failed\n");
 		return -ENODEV;
-- 
2.56.1
