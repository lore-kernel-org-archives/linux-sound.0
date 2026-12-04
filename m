Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796364155;
	b=fiauFAn72Y0goSZN7NddDTbZJ/1TR70ESPc6RTmGYodNyphT5TPyUB23DcJmGQzhLIoL
	 HMZKgC0O+/Fk0ywDG8ZSfzcTMvHfYxxFj61wlTDAjGr9vxaTnFcJzefUGkggNb3FRBlxb
	 cRL5lqeV8nzb4dMj5ICTIo/GZyHQm0SaYqg6lEDdOQvgRFANCA/RNrxlE1dOdPFWpXz0u
	 JehZSh8oQdtbnZ8L0ZnVLDOd/XM9zVlJeiAXEs98u3nb+mqg4eN/65MxOs7XLuBaixOkf
	 yLeQz/d9S7cjNHTUZbja0E1K3FHV4NtjbN5Wn7qj6U/sO/E2Kc0CqdKQJIMqLpFqaqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:In-Reply-To:
	 References:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=0KVSTGEHPblM4lLSvmEAEfABXpNvGXHUec/wE9lcs9s=;
	b=CUh3wYZ/6b4ij/GRAEdGOhUsylJ9cTMcIvYYAmtZ1ggafaLBl16RHeCp+i0CchU3vBpH
	 eQ3bbFALiR+ZRWmySjOJ83xYt0wLBYn5KQUCkZ9RI4R+7ArE3LLOJENhma9Q8AEEpbazR
	 X3UGMtJFF3R5FJXjf7zFqqAYafMuA9XFzNeOSU0r9Ivgga4lcrhslQKmvaR7L8ksbcXvi
	 YUQReHfe76pi9uZj4jWFtg7mabmqTFEgXfFeTJyU/6dFiHCzUydC90ZuCOckdT/fk4Ue0
	 7Z6UHD7DqDlFc7dxyPZ8jDgFcrzeiby+ZK4JTlU8Vij7QXekApm1GWhpgQiahbAf/Ww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BNh8+bPy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 054A9606A337
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 06:02:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 054A9606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BNh8+bPy
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67dae7d3f7dso605561d50.2
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 22:02:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796364154; cv=none;
        d=google.com; s=arc-20260327;
        b=Zo3grKsgugh8p0GRz2TZGH7j/bbh9fgT3TlLM6Cip3gGoQ2SvPLx3TTsv85xQEeFkk
         NrHrTDbLpW7dEDD50o618DIh5xOm5bcI+SPbTJ94X44YL37+UXCD3WK5oreqsHzynW/M
         A4Vu1WPaeFh63T0lGO6Q/4jPz3aTyifFm3Y4IbDZbQdFfblrf7R02bU6ZSwLVZuIF5bo
         1X+TuRFjU2l5NxS95sg0qaj13TBdJX+T8ogWelxGkVGJp/JIzkg0K0ErlwDKTvOzoGUM
         rtsBuJ33BtJcprk238y2wpD0xnGIVeFUugiTaeyEQnxeXOWLAkvDIyOzc+bqjdi+33Pk
         nvwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=0KVSTGEHPblM4lLSvmEAEfABXpNvGXHUec/wE9lcs9s=;
        fh=F9yxh7akCzdkImB/PIFpFwfTpoaHLf8G4X6tB+7l+go=;
        b=oCpaUWNa0OanlkVZtSH13bzD0+aq/hwvqY4REdvDV4DehwqOYAXgNBh/BHl/3j67MB
         idbdJD3Zy9OdTB9zz8+Lj/VxCZ0PwtFJ3oZtiyx9W0LukdpPzAqHxvRnrfbl0bMiMgZ3
         Ao7Dw3nmYp5Vzx70K+uFnj+UEp/dmGOfSA/rI6zfP+KwO8nIdAkzQxmDIEBznjFfWAko
         dabmnPjhgz+vZneOgHHYynFy+ILWXSvFdbQgpUuDT67OjvdIm2se4pTZ7WBU/zHVuCMd
         YuwEFOkv8RSYvrPigJPVFVC+usNqkMaWEV9oOW7FplDOQwNwDZ0h8JmTZHzdQ23DKsxF
         +p/A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796364154; x=1796968954; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0KVSTGEHPblM4lLSvmEAEfABXpNvGXHUec/wE9lcs9s=;
        b=BNh8+bPyTPLAblcveTXAkJzB/A2sV++LmJzOqBqM7rKTzfTBo91J3Yh8scQRbaEuq4
         3MNqrDpjf4YX2ClyBoO/rlVFxwzfEcV+loSgX7GsEuuk1ibRYjNnxyGOMiYwUFuTJQg3
         oKUcGg30Mbk6I6J01/rkNKhopQmQZl/reJy+/4BeyxQaBsVQ2opnfzZ/jDEp9oZETR8F
         jXSILIKfSVk0/9cNAJCo/sZUSmx8cSEf5WSfmn1d9Bhs3oyxokkAmbamPmtlBPCld5Po
         Q25q+HaHgNWG9xJn49XvsgPTNaG3MQRRobAjOUkQWYF+xlGqE64RHXh6mzkH5lod5R5L
         yUaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796364154; x=1796968954;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0KVSTGEHPblM4lLSvmEAEfABXpNvGXHUec/wE9lcs9s=;
        b=veTkHVnA+bkaFz/LuLGTcLrp1z59JjQI8h0e2q+SnT1/rEVsRqCLY7rREs0MkK3dTB
         j4CXJRFv78DwsTFvMjcLVIIn2Lf+3TLnwlfpac806NnD+BHbmoS91eJadSKwakabhmTE
         Ksq6udTjKQoz2DXrPXaf3OencruoakguAoFuXbTtsP2bOXzbM8FL6d9+lzGEJw0uim6A
         BJ/bAQs/EYwcFvYtc5ugqC7rzN4KocbT2klyV0wmIU5qcPoAKwMDzVZqdvPxKY3PKG+J
         B3fGs20v39XG54cLkqcU9HQqcVpD+NaEmaZX0HV2s069eYo/T1itAmFNNi1oyE+co3eI
         D3+w==
X-Gm-Message-State: AB4q+uF9r8mqSJovfZYsz3xAseScc88bPr/oEfscfoO6wZt7Uh304wRU
	kL6weK27QfP0GmxnPRsP/tTOUaz//Z27HPOkxMmnaA+pkVqTkSREpj7w/49p/hNFpKoXs8D0hJS
	GlPnLDGWUrkTLEJu2SER4ctqPQ0fFr1s=
X-Gm-Gg: AZFdTZc56DbSuD1TatZbDXkPnm/ZAFD4dm7UDhmdaU0ylfzD37g/DHP/pMrbz1D9eHu
	J8LjR2DLToUOkUihzD5nLKSVeDfZFWL2n+Ca00ax4q50JdrUO4NWl3BfOxiiv29zZCTeaKBjnYb
	6wd9w4uVyBkkXWVW0rCebJ7thWqA4vtVqutq9dmlkxRte+gYg377AsIhrNgRDMO7QartAn2gmCY
	Zf0WZq5+Mft1wEfan8dwZhuWsRZKxX29mTB+syRBwJakKt79JucE5QBbThwpm7rbW5fuMxPH7co
	ojnz4WsgN1KtM3DnxIdama+SN6jVAD8s3n+YvjxVk02d0wQyW5k9gJluPkQB9Go+z89qH4lAedk
	TIAJR+jWkbKdXKOB+hUBp98radWg6NkcWzw==
X-Received: by 2002:a05:690e:1442:b0:67d:af50:e541 with SMTP id
 956f58d0204a3-67f6ec5e37amr437018d50.29.1796364154004; Thu, 03 Dec 2026
 22:02:34 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 4 Dec 2026 00:02:32 -0600
From: MuXian Chen <a18165943161@gmail.com>
In-Reply-To: <CA+gYdc27pKrwvs5CnkTq=+uHBbqNhhDGZJArH_FOiXQfFJK5XA@mail.gmail.com>
References: <CA+gYdc27pKrwvs5CnkTq=+uHBbqNhhDGZJArH_FOiXQfFJK5XA@mail.gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 4 Dec 2026 00:02:32 -0600
X-Gm-Features: Aa3M54pPLoR0L7Jv1zLb-OzIvbyLK5P6tjUJ0cwC9evI4zSq3wqqRi9cjPDgvkc
Message-ID: <CA+gYdc3V8SBjfcieBN699V=EqfB+5jOW-3L3jsj0VBEs=+Gzgg@mail.gmail.com>
Subject: [PATCH v5 4/5] ASoC: amd: yc: refuse the ACP function when no DMIC is wired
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
index 943ab3e304fb..01c2b2a3ca04 100644
--- a/sound/soc/amd/yc/pci-acp6x.c
+++ b/sound/soc/amd/yc/pci-acp6x.c
@@ -181,6 +181,17 @@ static int snd_acp6x_probe(struct pci_dev *pci,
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
