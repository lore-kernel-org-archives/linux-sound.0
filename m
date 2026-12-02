Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796242640;
	b=2b6q8XVz5duMwB+3w3J5BLSJBAdXxmEcQGrm+RNhVir00RV5qu6xHww1scI8UD1DF5Q5
	 2gjA34qJy1ZxiqMy0VZpKgoMgXrnLUnr4/4nEE3gJEPaBYY8Fuo3JaUma7sOb9+pfO156
	 gWAu54IqZjrYuf3l3d0gDCMUZmyW9dS8dCk6+ayhjapXvKQmtI3HQ5DdUG9fEq7s9mkX/
	 spODg13zr/ysEbUxMXwMw6XuZ4As2aQyz+V++brFmVQyp2jAKGC9/yCDeWDCEBfeUSQFu
	 wzMEeahBjzrrt0xjc9uaNXvVxnN9tOTsvsEBgaqH6f9oAWlP2idLi+cA+VLDqikD7hQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796242640;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:X-Mailer:
	 In-Reply-To:References:MIME-Version:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=Fp9KTdoSTD9QnJhApU6Cn3Tc1NYrfkVHyb/OqWrZJG4=;
	b=ndzjrWGkiQ/FsTY6Fs/elotea4aLGRULPErZaAtHI6k/HR03qjIUSbaYuSa5sA1S74ty
	 cFbodKngWSES74XzYiX+m95DJRywplOGeO5tYY6jrBX6eLQ30kJDYLrwXvRAOzOsyR2qO
	 QhwNYVK3pSfa8UY00EWaF15oA96wXS46mTXZjb+7RcM97DdtfXq7Hi6jhMwH32Liw3+D8
	 P2YgNQXPoGKge7Fnn6zVP4y+KBADFo+tBVVTOUBg0j73UcsblZCn3Zw1zte/rxE6DURVI
	 92myU3Qf6igCziGDLF0mtBSttaS9gc2sMAS4SGgjkVLmpKhq8CYqdJomN0XUBk106Og==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hwuHjgFY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 041E5606A334
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 20:17:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 041E5606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hwuHjgFY
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b30cbfa628so100533057b3.0
        for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 12:17:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796242639; cv=none;
        d=google.com; s=arc-20260327;
        b=PhuyeBiuT09/Qz4GjNLTtGEQDDhIgvtrRDDHPoQl12Y7AQzzpNU1geb5VqVhhdkzsA
         DnTURqYq1aZ4lC0tZYcRtPvnqBbm+tesnAJuf4maJHgnupSPm8A3/2o4aGC7acwfXJqc
         cwTJFr3W+smfqaDCYC9wO4hlLJKQlkhTNJjWP18C7TP6eLnnZprOJmj3yXcOkq4PpXLB
         3/lbdneewOn4q3u5GbZzJ8ytGGuNzQD8ncJ38zPI7+Rc01+Kg953iRVxChfY3au/k9CA
         QSoX/soHLU0ILOFZC+iEbPcPAelcR4FLI7v/zDrAQ/oG6vguiDxP3di0IrSh3ZMDvJi6
         lIfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=Fp9KTdoSTD9QnJhApU6Cn3Tc1NYrfkVHyb/OqWrZJG4=;
        fh=19Akz65t5ptRkyug5BwWDBMK5sSsoxD0Ah3S1gvzmL0=;
        b=AeSZ921JrFoK1kBfv28b4l2nTdqCfMRUUQW9fMqINYVnd5QZ6SECt2dBs2TEjpoCWr
         2CjN2ed2JTBWWoQSHEkd9DJq/xb7oSUE0Cr6mRbLrsPVZaMPdrV7nS1ZljebCyxYvQgM
         K3yjZhHnCr9vzor+uy0mEBJBiTLFmwdBhq8xUon+G2udLUzU0TQv7DO1lUKdEwIpL5QJ
         a/97ENP9qExw97U6zmBp3S8EGg3Qki7/vxfegCWwlJOS5GK11FPzZleZEhzNTR/Wspiy
         1ieJgq6EGg81OZyru8rOtNa2bAvFWklFLr39xtP64JnTqX32chPByKRn6QM6JrYUOc+A
         RkMA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796242639; x=1796847439; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fp9KTdoSTD9QnJhApU6Cn3Tc1NYrfkVHyb/OqWrZJG4=;
        b=hwuHjgFYQgDAEQgxhvMpM0jA95czyvZBisZgC/OQ1KkNVeQjDIgoqHcCDwOHwlvkG9
         JVdkvoK+ldC74Wu3LfRoqAkmsx30HKgOtXl5wivi9aVOpljTZ1EuL8ECs0a9+0SNagam
         QorYsbN/K84occW1KEuShr3STPHRUUrECa0fU8tx3ojzOR6gNzhzHwKHDsNVrvLnurD8
         yeJ2At2vcH1VkFz48NmMb7AZWB1i8C5u/KN9RVM7i85Gy34LFQT1obQBRPbSYuBbLJFi
         kI3ti4A1M5sjQBkcEjiC39G7Jd3yzZ2UdulGOm5Ln8JwzY4BbEbBEjgo80IYa14zoPFX
         6Z2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796242639; x=1796847439;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fp9KTdoSTD9QnJhApU6Cn3Tc1NYrfkVHyb/OqWrZJG4=;
        b=1k2B9f5H60XxAguC3bPhQx+00U4bpNKKpS7wPLvONyj1Bgj88Me5cQ8owRYgSFM8NN
         +RyhJmJRWMYCWaQn8WyCfx4KseQt0FTjUYFcLfR9y03mU6dTdVGT+84xJB8MP52zFiB6
         GorCJY0Hy81pk3N1Smo3dSnBxWr6EZRaaglBv8qXNRbqKfbor23Xt4SKYD3t4acVbGjI
         DXkFLQMHMSGduYaU3NSkWdI8YSmcYasHG+LeCDGXzlLS3HNR+ZkjRn57L/DNoG8+Bcne
         zVubhT55naIvxH9EBeUOJ6awoegdZM5kF9vLuvJyfN5wA0CcwOlgGuukDDEaBPCQQZ5W
         7DOw==
X-Gm-Message-State: APuU4Z/+kgTf/pMeWEMZFp6kQ5Lc7mdDpuC/0gSQaGFYJ07kZh5POGU6
	KjjBgJNXsvOW7wvfhAm9cWfdF1HGfiNLTZJFYxYMuV/q8XsYu77UtQ9163rMImImKU/mdnHOQuf
	NTzm5nuoN5OV1D5FLQOLvqThVX8XVtKs=
X-Gm-Gg: AZFdTZe9V+xa9gv0tI92CkXtSzza4AvEm1qdCtrgdqQx8XhzOKN66YjDAZCZpp5Xw5x
	VY4JHBiXguCvEFL9Z6e751r4fOXx+VXzLBXx7nCvsfmNGgi6hxL03kESqZDWOTJlkrorQK4+kSx
	FKCpB5gLMbm+5SAjfbNTFg3EXc+lNtlpZN69jX90u+W31F1U1iNyGxi7FODk8Gsj43DGRP37eq8
	nJUgMQ5XJ+unmV9edYwSI6vKlzB2ar1WsC0zne9lUKCnP+usOkXUDzpBLKh5YKowR8Eo0LLDgEA
	Oj7+PG+9AMTIsSCdx7y21Hxdw+bhWRt1ypPn9kSeP13Ph+jrOREfAAXHnRbUOG/+lbHOdPRF4eW
	UxLkCRk5r2YygL8EfDBMLMrvnJyum874E69Xk
X-Received: by 2002:a05:690c:6e89:b0:8b4:c615:62fa with SMTP id
 00721157ae682-8b52051c963mr169863347b3.61.1796242638973; Wed, 02 Dec 2026
 12:17:18 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 14:17:17 -0600
From: =?UTF-8?B?6Zmz44OB44Kn44Oz?= <a18165943161@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CA+gYdc1s0cfwMe2an5T9-LFHe99v+uGhQw=+ELYk95NvXA2+rQ@mail.gmail.com>
References: <CA+gYdc1s0cfwMe2an5T9-LFHe99v+uGhQw=+ELYk95NvXA2+rQ@mail.gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 2 Dec 2026 14:17:17 -0600
X-Gm-Features: Aa3M54qPqB8Md1tjUiK1ZbYnpGbh76Mc-cBsgUhPn7bAGhmwaeejJ7reL6RGLIk
Message-ID: <CA+gYdc2omaR1ajhfNyRq-2izzhN2_AxEFq6rJ2VmJ7M6rS+J9w@mail.gmail.com>
Subject: [PATCH v2 4/5] ASoC: amd: yc: refuse the ACP function when no DMIC is wired
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Mario Limonciello <superm1@kernel.org>, MuXian Chen <a18165943161@gmail.com>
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
 sound/soc/amd/yc/pci-acp6x.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/sound/soc/amd/yc/pci-acp6x.c b/sound/soc/amd/yc/pci-acp6x.c
index 6398c22d938c..e2075f7e771b 100644
--- a/sound/soc/amd/yc/pci-acp6x.c
+++ b/sound/soc/amd/yc/pci-acp6x.c
@@ -174,6 +174,16 @@ static int snd_acp6x_probe(struct pci_dev *pci,
 		return -ENODEV;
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

 	if (pci_enable_device(pci)) {
 		dev_err(&pci->dev, "pci_enable_device failed\n");
-- 
2.56.1
