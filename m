Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796300016;
	b=ZmfZ6M8ooQYWqp4P/ACTFcHH77SgbcTAHB9PdYCUdloJZjJ5ahQYKtnJaFDUO643ekhY
	 SV8kbcX6rYC5J/c7tG/gOiY9+/kxgETNSBl6CUeNR7siF4gp3CtCUvTPQeFmTVilcIeEd
	 uukVWHEf/k3torxXIcV4i/GOnYPbQA7hY3rnlSgQhz4Fn0fO8XVM1D241jfP+SNPrSTJO
	 vty2Y1z2nIkBuPT7wgauPsnR9dJQvmQa7MQ3RqHa83pzobtLhtrngaBbRjzfkaIujebyR
	 XFsU2ptaVTkL8xenhysmeT8dp1Dp+p2JPHDv0rZKZpaU3CpfyosPv48LYrtsylWPYNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:In-Reply-To:
	 References:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=GLlp9Fmn5mNnCJbz3Picv42MidMZe8zaGjuYHqI4Cas=;
	b=Uno+4lunloywX6RKHR16clgFfSJnOdXAKhwrab/wOX8KQLzjzpfEG5JgMlIK76/NMOR/
	 xJJ6Mw9ONugMgNyO3SG7Hj1nfCnV2ioERVa5N7QVXnL8idUZOwJL57Y0Kg7/ZEnYISRbG
	 qYN13V5BbT2leUYZTmHCqRwSpCTl3MhCSOHzx0BTssSx2WZrAZzKUf2cM7dCHNsf1IB+M
	 Y8h57mw5hQZQTI/E+F46DBSI6t7QbTR+YcH3DXgXITtKfwW0rtmv6OkGtvg9rkqGWJL+r
	 BdVGdI0k2sDJpkn5ka3yJAJ9eQkoVjrEcWjCLx2DbfjiMI61e/fBmrIY91yYp+jMadQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kuU8CRB7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30018606BCD8
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 12:13:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30018606BCD8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kuU8CRB7
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67db1f6f50eso15216327d50.0
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 04:13:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796300014; cv=none;
        d=google.com; s=arc-20260327;
        b=B5gnbUwQWZar8t8g/TehJYGsmGVEk58LOu6gByGb5V29k6p67xAnJlB4ZOVmsIww8P
         UsDKH/DeH5Kt2gxt4A21r6dEt5unrDZCufL31XnK3P0FlpGuMencbmiMFcDPOBrFgrUC
         TkrDGPfsuW4w9YtaI0zefgcvpGUSFMPwUCubkx3g9BlOy11xwtVDLJzkTpwcAIuMDn0i
         ccP/H09Qi7/eKLqYA4F2rOpBr7MbZ/hFRCJ81I0bXN+wEX7gxnbXRcWSu/JSpU9GPmlY
         aRJP5mFlbBcAbkZJhMLAGhLWr5Oglbt5l+z4pKpCw+n9BwRSBqMPUITCXT+05J6jk1ZN
         f5VA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=GLlp9Fmn5mNnCJbz3Picv42MidMZe8zaGjuYHqI4Cas=;
        fh=F9yxh7akCzdkImB/PIFpFwfTpoaHLf8G4X6tB+7l+go=;
        b=KJju2NQf6umQXrg6aUOESlImhr+9mDlKzG6HK0GQEqqTqY/90VRiFqgCHrT5injMKh
         ejo/cwki8T9pGzJYJQt+fYM7QgETiYqWKr8/McU5cuQzEMAuM/d9fzc+PSl7+Kze8lom
         ML4CowO8egkHuh+xxgI83ZNtMlIbHu+1tOazRvNcDWnyo45xTk5Ld5LKKhUMY84hP6jV
         eVxgfNhxKulQdDRDWr9CeBgjBWqDft+XelJCp+si/9m0x8Zm0z+bPzrl3376RwuX9uQg
         ZRPj3hfx8fy1vAXTYL33BeMt81MQ6o2EqjNPA6eKP3d+/CLT948uB9lns6CoFw079JUN
         d/7A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796300014; x=1796904814; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GLlp9Fmn5mNnCJbz3Picv42MidMZe8zaGjuYHqI4Cas=;
        b=kuU8CRB7bVzsoeUGGfYQ9PAphhJtRqNp968Atl8icvnzu69ePXVskD98TAJRJO6QXy
         3eH8V3Xug7b48NxzgIqC1UWHP/0QvFr8Uxk6PiH8VS5eIGzeE50k3mTEN++0E+O1QjHd
         VPenz20KTFhD/iG+oTdO65orkZM+aBEkEdl4ayzmWWrOFoyAzbloxHoFZC4i5bqs85nR
         GPwaZcGgYrmgbOIlJS9dU70HdChwgIvizvNV27a9oy9VcbanX80U+Ikqn6lq2yESFHdj
         CDpGVGGdyOc3GeCGWYtg0DF6kfJECsSCi0CxoqdsbFF/JrebSGGj1mEMd9uJiLLOuZPv
         Zgxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300014; x=1796904814;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GLlp9Fmn5mNnCJbz3Picv42MidMZe8zaGjuYHqI4Cas=;
        b=rTMAmPEmGRK9DPaduZwLzWR2lDV2WrpP4CMA+m0/DvjQN4tAXRshXDbDU28amrW++O
         /3xK70phCRVkQNJ7sOed5JYmsCjPtgTpPdik8Bsg3qnFc1ou0jjwhS5GhC97tq8+DBVA
         14KNYe9ZNjDF/Wk8NhBQqKhL4mm6knUFX2Mx8exP0IZzRvSqFlF+Irn7EhgCsAac8+1H
         7gI+XlNTI8hMR6oiY7H5VQpKyw4y91TgM+Asjo4ZUifoiPuR2gM2TM6NPR3Wq7Zma57I
         4dmRcBGi1skiSS/BD19zfGgAwuYgCPoPqd//hTH9YAErcplXI0dZQ6HwXZaOTAU911Yl
         MBAg==
X-Gm-Message-State: APuU4Z8x1e9sJOJCvp/RPpOS9rFb6Xx3Q0iySzfVAGXYV97EZSsuMcXQ
	zibU1tqnFoRMGTqiAxZS8fuypXqpimWa8JblLFXwKxcG01Pom1orK5ro/hgtC08zkqYcQ6eQmWa
	4vZmI9ikeGMv+SmNphWBOGE3ax1cA23w=
X-Gm-Gg: AZFdTZezbb/WyNw5e/hBJpf9m3HsmQmMYU+4IpppRpuu/OTzhivBsNx75qDaHnggz31
	9Ap3myXoumJlO8Xyiru88PuE4D/AqJ54JTtYfSm/S1ZP6wZMkUETUcJjZoi0Iq/iz4nyeAifu9U
	lLx2M++3SzT2vMNwL15zdpddfm8PlYsjhHWQ652bHHeZ5pMGC2JV9OwwGWScFcrptxYcCZ9uy/i
	hEdkW701bo5e25KkIQmR2hHLc8ZFGL6w2SNjSmx4nWt9jUDsFEqM5tbWOrgCk2TaMXbNH0MNYet
	177paVrJFN8vAk1mZ7gLZycKqiR3a2b1hFKxPgz20wky8tSOjiNunrw2JeaBHAL9NxTJ528u1Fb
	iZaFJjDJacgtFcjli52ItFcaEuGNmtVqESCWVOA==
X-Received: by 2002:a05:690e:4012:b0:67d:c046:4f71 with SMTP id
 956f58d0204a3-67df43d2bb2mr22787651d50.23.1796300014255; Thu, 03 Dec 2026
 04:13:34 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 3 Dec 2026 04:13:33 -0800
From: MuXian Chen <a18165943161@gmail.com>
In-Reply-To: <CA+gYdc1KpQwGfyd6zftf++yTSu3uQxdqCt4rh7vua9OKQR=RVA@mail.gmail.com>
References: <CA+gYdc1KpQwGfyd6zftf++yTSu3uQxdqCt4rh7vua9OKQR=RVA@mail.gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 3 Dec 2026 04:13:33 -0800
X-Gm-Features: Aa3M54oK4l7xtfD-DUxdnzXLJoHU0P_g_WWboE_fzLKxokc5BdkVCuYUt9QmQUs
Message-ID: <CA+gYdc0CeHXRtbEp-GtCWLpTQRLjb6WTXrBAKO9WNkB5JDe7CA@mail.gmail.com>
Subject: [PATCH v3 4/5] ASoC: amd: yc: refuse the ACP function when no DMIC is wired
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
index c987f6c..5566b86 100644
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
