Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796322623;
	b=DqXR2+nkckEeyPRQjAPVSpsGoUE88L3hM6As+H9PZOwX7nny3Oubl+LtTAjF8++iw4PF
	 L3x1yWnAzwfBK5IOH4RpOTAVDL5LmkYDldKBxM1RnWHxZlGMo7i8X0G+2AkhX+O/9n1m1
	 qmtUivtFJCQUcMFFah9zzA0QGqd+W/sizgI9ysg7y0Tk9LNJCVyKrtGFarq4rPjZHcmNn
	 y+HSjlij8Re8ClpbTddF5xQ5tg2+j6qN3hEx+gB/JK4+zdNuKdfr0RpPswYN21ZQOisdn
	 w9olroM2NpOeu1NMaN4vqDR24YF/6FXKe8fcx6xO+H00xan2RlsdVEOeMZGV6MPgdUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:MIME-Version:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=f4WrGqrjkG7fp9CzVQfQm066fI2R+5e8c9gPSqPD3yE=;
	b=zbLKYSLZ/kEcbSlvE5/V2PCC/zUV/F573BBUvbOzUSpnkaz0DHe1xdz99AB2kT0Se5JZ
	 TDcLxVBOy+z0b+MSOeTdJFCbjP+qrhp+vhs6XVRdqvUUUh5PDze0ARp65HQGRZb321IzY
	 whcfaeZxxewri+wKYipVuHqmkkIkY9kBve/2IzVDl8FHdw9qd7pWq0ZTnyrwlW1uUZDJM
	 /Iwo+o2g+djJKeMXr63NE/nodz+fNGqtJgGNCwkf2KNM+UN8QwXrTBPYs6RkFcKRq+SN2
	 16C0wC4PE7g7wHxDTP+wIVt891fdAKrvWqxpA56wk0/pgj+kSVSqJxs2wgTOlkQSVPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dzTHhTea;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E94F9606A322
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 18:30:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E94F9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dzTHhTea
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-67990a45e02so83826d50.3
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 10:30:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796322622; cv=none;
        d=google.com; s=arc-20260327;
        b=ixz/1kBriUUVuqojzfhWYtL4lz8Mj6qukkycHCKJOn2D8hlFCKzvkZ+l+hS5bKkujg
         kW6egaRVe5db2lFouAs/sv1P+RNp0OK613ynLca/9KRwYBtFxokgjVQNIXlhQC93s9k8
         eEOR6Bc56+leGKHVryGhAwytbxz3PLXCX0DhCYjZ6Q9dJDCCmvhYaRYHCnb9iYkNxHG1
         7B9orE8HzEvWm1DaCB2S0HXsfNg7IOQVOlZa/btTg+WINatJ6b1BydHQ1iV+1fbofY2v
         21aJdd5/lbhMVoP9sin25xq8uXMbwjWyeAcb8MS7iyloh8KvAuOh9YUVpRD9bphzkVA9
         XLbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=f4WrGqrjkG7fp9CzVQfQm066fI2R+5e8c9gPSqPD3yE=;
        fh=F9yxh7akCzdkImB/PIFpFwfTpoaHLf8G4X6tB+7l+go=;
        b=NxX0zDlGcVASoxbMfK7lkzTLe8KiuzrgXr9eoZDcR4HDJenyt+Igz/WBcNEZMG/O1j
         eUKj52Cs9/B0/wwrm+SpjoUkrKhOxfCjmfrn1Z+eYtnDkTPA5FxQSH1RCIMvLKjwYNOK
         8upjwaa8cKw2buNnRpJsp5X56D0j3Y/J26BI4s9yIoG6ex7dTU0iSVwEyfKCCSLoBkqF
         iW1Lyzvtz+npX4JCJKuQOXR5OIjeWwUp54gROWHJPdXY6BwgBY1oGIduojNsm4askSLC
         3+DcrbvNUPlsbO6tl15QP6+MHilyVjbX/fWm9/nql0boRqZQVD389WCQzRDglJRyZibH
         iseA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796322622; x=1796927422; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=f4WrGqrjkG7fp9CzVQfQm066fI2R+5e8c9gPSqPD3yE=;
        b=dzTHhTealnixWaa/ocZEOgyWDe8pru9mmwxndCCPujTUMeuE8aUJ2UuUS/0v/dRUN+
         2IS81YAhC06ByzL9uv53QfQ79fyFlF/FC9CTrL9woWrLOG3vnxx7QH1Hlcd1Lqz1+Hj+
         BBomAKS+dm7malS9GNbURWAmH/VfZVWmtkuEIg/Al4Zi7VCLBzcEn5WRWH1N3W/vujZD
         z0OugTHhSiODzurIU3zWJyaUkUNUeIYDIWO36tTtCs2YWjzPUIA5dwpOZUEPELtHl1L/
         7FXVLQR2JSyAiyxtOeerM6G6tke3LQv9ettz0azhsk1MG1Q7mg0jVEsdH77gSPyqigan
         Q14w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322622; x=1796927422;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=f4WrGqrjkG7fp9CzVQfQm066fI2R+5e8c9gPSqPD3yE=;
        b=OCR5EQ2t/BJRB9e0BGU8tRA8Xz30ysiyrgKlEHvQBMODl3xb4Ag/869ViukaaBW9bc
         WSDALR/RDYjBzgp4AgGDJpKAadMPEm4G9SpbsUzkPhSB9X9SCFkfm2kPY1LbUR7Jr6Zo
         P9zN0OAhPyRGmHfdtiHf1usXqBgZdOVC/WJrmkxLfGn3o3yKfPzMQB2lYXwGKnuivasf
         O4LzlITiSE93qFIL2//vAOZSe+z/2++wrQfKTCNzgdKzntT1aweAvOKnkYpn5ca/Cv/P
         MdA47/BYPmE8qw/Z0P3oLxCtkuneq63FgEwcQ8aH3htycQ34DFhYo2ent59+XsBQzjaD
         lJTw==
X-Gm-Message-State: APuU4Z9UvJlt1apgFRud5F4MbSXawOGpVd4eELMcAc3P6E2nrn3V7DZT
	mSDDN7DSAT9zbTI6ngpf2Ov6g4HUkSydaEUhgTkBr1oNPq9dKXJAwe22Pu3lIl63AxmiKLGPX45
	DX9hBZqfVatbCDmSXjLzxvrnIx1wqiNY=
X-Gm-Gg: AZFdTZfvofO5ytKSNSu/jkhl2RW1kPe8MszGVkoyCteHaBLL1C6/0ofi+GJR0rZexnt
	6nFZjWD6QOOpjRAsEgocfGacBMTCW7VkHlgzmODlB/5kupq0hTsfmdxBa5IdhUb162FtFMCjzuW
	6MhkCaRxVMoHhGn6h3M6oYP41G/7CYHfwaKzqMvOutPrf3HqPTL4yG34W0z+MBXi7BB3H8yT8Jp
	invyI413c0W9HwcqeYXd4oLCOg93XPmPp02DPIPVQb6bgr3FNGS7CNVP1hvD+JAR5ZK0n+iu+WH
	FruaTmmFXM8xYJguBxUaLtpgi+kIEDECV7xLOwA70us3P3ZPQaZOxuMbVE4SO0+AfbWihJhafZU
	QoAo+6Ik0RwkfAo2NnzfyspJNTe+S4zBwXg==
X-Received: by 2002:a05:690e:80a:10b0:67d:99fc:2e48 with SMTP id
 956f58d0204a3-67df441fbccmr16874316d50.47.1796322621756; Thu, 03 Dec 2026
 10:30:21 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 3 Dec 2026 10:30:21 -0800
From: MuXian Chen <a18165943161@gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 3 Dec 2026 10:30:21 -0800
X-Gm-Features: Aa3M54pzV3HpyYWBGv01ml_Ufz40FSqIMPHNfSUzHrGzntvtf37qiyMgijBR_48
Message-ID: <CA+gYdc15PVpj_DvmnN+mEutMj=k4QXUwRZbOpk4=ioh-tdPi0A@mail.gmail.com>
Subject: [PATCH v4 0/5] ASoC: amd: yc: do not bind the ACP when no DMIC is wired
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Mario Limonciello <superm1@kernel.org>
Content-Type: text/plain; charset="UTF-8"

The ACP6x function is present on every Yellow Carp platform, including
boards where nothing is wired behind it: no DMIC array, no I2S codec and
no SoundWire peripheral.  Firmware does not say so.  The ACPI node
carries no consumer description, and the _WOV method on some boards is a
template that unconditionally returns 1, so the driver cannot tell
"present" from "used".

Binding the function on such a board has no upside and a real cost: the
probe path runs acp6x_init() and the runtime suspend path then gates the
audio clock (ACP_CLKMUX_SEL = 0) in acp6x_deinit().  The block shares
that clock domain with the HDA controller on the same PCI segment, and
HDA can end up with

  snd_hda_intel 0000:06:00.6: CORB reset timeout#2, CORBRP = 65535

sometimes without recovering.  This is the regression analysed in
https://gitlab.freedesktop.org/drm/amd/-/work_items/5529, which contains
the amd-s2idle reports for df4148a5a3cf with and without the commit on
this exact platform.

This series makes the existing board list -- already maintained for the
machine driver -- the signal for "a consumer is wired", and declines the
device when neither the list nor the AcpDmicConnected property says so.
Nothing is enabled, mapped or initialized and no register in the shared
clock domain is written; the PCI core suspends the function after the
failed probe.  Boards in the list behave exactly as before.

Patch 1 is an independent use-after-free fix in the teardown path and
can be applied on its own.

Patches 2 and 3 are refactoring only.  Patch 4 makes the probe decline
unlisted boards.  Patch 5 adds a read-only module parameter for boards
the list gets wrong; it can be dropped if it is not wanted.

Tested on a MECHREVO JIAOLONG (rev 0x62), which has no DMIC consumer:
two s2idle cycles, no CORB errors, onboard HDA and playback unaffected.

Changes in v4:
 - rebased onto the ASoC for-next tree (7595ea9); the board list carries
   the entries added since v3, and the patches were compile-tested
   against that tree


MuXian Chen (5):
  ASoC: amd: yc: stop the shared IRQ before tearing down platform
    devices
  ASoC: amd: yc: share the ACP6x DMIC board list
  ASoC: amd: yc: ask the firmware once about the ACP DMIC path
  ASoC: amd: yc: refuse the ACP function when no DMIC is wired
  ASoC: amd: yc: allow forcing the ACP DMIC decision

 sound/soc/amd/yc/Makefile       |    2 +-
 sound/soc/amd/yc/acp6x-mach.c   | 1028 +------------------------------
 sound/soc/amd/yc/acp6x-quirks.c |  897 +++++++++++++++++++++++++++
 sound/soc/amd/yc/acp6x.h        |    1 +
 sound/soc/amd/yc/pci-acp6x.c    |   30 +
 5 files changed, 939 insertions(+), 1019 deletions(-)
 create mode 100644 sound/soc/amd/yc/acp6x-quirks.c

-- 
2.56.1
