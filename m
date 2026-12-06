Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796580103;
	b=vRHE0kcf3bHLnF+B/kbyJhFMDg3zqNixh0Fy31L9XlTZUbtfL6FXWQu3X9kfelmvQ1Pm
	 JH2gvBfoGb+lf4QlPKfcon9guSwA1f1pT63/ggggrHgrOGSPNyysMSQUx0T/RWhD6jETX
	 K29HMUzLDNozAjC49BMbFQiNInlSV8hCg6kB2hqvnk5NxniLadndGkZCAKMAFCRVgh55n
	 0s2AIdipcodTCP+rsPTjbIGT8K/Ug6vBLPPlvLRy5ePGEXMQ8qxUgzODmScd5lJCUgZNa
	 Huea44gnRrCLRAKUbOb3w7I9pCHTzuiBIGYxHMqbYS8LpyJMcCg77X0jpb+XAzu06zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796580103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:To:Cc:Message-ID:In-Reply-To:References:
	 X-Developer-Signature:X-Developer-Key;
	bh=NAZgEsaYPqPSL9ndj5flwo0b0Ji5W6LVizM7FUUfUNo=;
	b=pMJouHwX0GPTXdXE4tC48zRyj4PJXdbBN4Rk09+NhfbBoaMVIMD+b9QkzENBFzuQAJXz
	 Ln+/5qFQ6jMwkngzqi1M2tbtUkNqfeHNorTEPkVFWe/+kEiRjns6P7udHwg2vbw156z1e
	 3aQVCsFQsgMYURKYh2KzH4YR4k6N0uKw79j05i6x4FGdyQwZ+RwaFpGTYtBrah3ydlbRC
	 Qbz52VNgDM/FyofmHYS3q00Po0CNML8qne0pttJ3WTz1ROKR/Dc4T2qYiwK8B0KW9Z85Z
	 URVlBY7FS5GLurthyi+HLjYC1i9fUtMtB3nO+UrYAOGZUStlBvfNMU84WFb1otPgxpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ql2yb2HV;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57C3C606A31F
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 18:01:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57C3C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ql2yb2HV
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f07a960666so25205695ad.1
        for <linux-sound@vger.kernel.org>; Sun, 06 Dec 2026 10:01:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796580103; x=1797184903; darn=vger.kernel.org;
        h=references:in-reply-to:message-id:cc:to:subject:date:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=NAZgEsaYPqPSL9ndj5flwo0b0Ji5W6LVizM7FUUfUNo=;
        b=ql2yb2HVtUL8A5FnxnKNvDf3kZ0K3Mc1ftMfWI+i8IKVDyH+1acL/vQt9xhzrGKmqL
         1Q50MeScOnIU4TGvXrtzMmk0DGa9ib08CLU56+pVDyAAui4Aoe3zLRP63kaRoP3oyRia
         G0iYuQyd5ceciMUBOEoUALvC5TM0LBBvC3TS1aFi+WpmEdV4MZI/kvjXhhY+Fk9tkPVT
         Kt/uy1T607cSyBJiaG4C1JXY/rZK9x6sGiEAWAJjyZuZyBcUFjigItWctNLbWveYz+YL
         Ir9U+4y7/U8omdL0q9CKHC6rmD1hB6r3YfzGFqqdgZpcdXFYNqKVNY0hyUXnrxncsZvw
         4S0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796580103; x=1797184903;
        h=references:in-reply-to:message-id:cc:to:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NAZgEsaYPqPSL9ndj5flwo0b0Ji5W6LVizM7FUUfUNo=;
        b=nU30ICiLLPXiCVhCX2b+/hpfxtd3ev4/cZAAca9CC8w+lG3j9Ok3+F6EbJV42sCSuL
         OsmE5Vv5iaQFd1tsyYfoYesMIKuwg5PLuxdFGDtNMJAdBF+FWojCP+DY2fn6IGX74jVg
         nZ3VDyZeUI1BGwHqn1KiRV+koeFpFMNYI7iaJssFcOBG+r72X/YwgfVN/OFHpD9mNkj7
         SIJKkyPVfhZHHaX8T3o+Jhh+lf+MmF7bhoB8amM6dSUMjFCbBBKTzDdOhJYrG5TskjoT
         KGgnOfJF0HDNlihoW9QHa6+F7DTFi+z7uPMMR7bU8WvoDzvPav9ruUL7CquJon0w5OYC
         siQw==
X-Forwarded-Encrypted: i=1; AL+hErFzpM6zzlABxKSTPs/55dSmF/jcdE18pxnGhNMyhiBfffCxFjkC+DVbbxPnBrwL5x2tnLJWwga2VhOVMw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFVowQnDk+dFetVXpDcTPDnKfZqq2MA38meFWL5kRwk4BSNphyZ
	vg+QT2u0WI06nH0H+PMQMjmvUi3Q7aLVKkOLANXQ7Wx8jVTwMa83BsLN
X-Gm-Gg: AZFdTZdCC11KJiCRe69l5G5NO5WnpvdZpHdtzt+s2sWCZbzelSIKaTY9NvVkFTWA6Wq
	+LypbN9Cda+w1Bow79z9wVx/ooe3QGqgyGDPACDuMU6yRLtz2ZtEP5QJAUToQHzG6qEP4C1xFdu
	3qeILeOImaWR+qm5tcp3QWeDVmLLOggXEDSF2V0PoMMCpy+iRMp/mXxn7p50Iw8LdfRDfLXGTjy
	rh+yNcqzIg9AVzDGIIgLwXBO8j73JOEmtWf+L1Sfc6VxUVMYfZO+f/FKh8J5aK+oIdn5YH69uL4
	Bgwm+k5EBWPvUIwRiy7UXOCzoUtMpquE5Gh9AHSKCq7Efnd3XA/rLs0BIybDJtKTOy8hPHbV/gD
	mjSPkr+//5DyYNt7RhXtKDycbX2Mya78ISuSRkxuMjwmMSPGrAEhhsqNIYDIEtFEoRKGu9lrwmG
	tPRahBr6eRkzpvYEntZk4npfbENYii3VtGEvYa+39VnZLZeH6Ukas+pvP7vSrMrHmAhXpCtHqcz
	b8gn4YCcwVYgDlpaTlhq8BP9So0kPGtUTe26LAf/OVxONc1OZQy7GkGAzkklXzgK8/Rzi1I9Env
	3eX+8Fng/J19ThMso5gxp67bQDrExr8hOc3l7Le9NbqckXGrKukeXw==
X-Received: by 2002:a17:903:1105:b0:2f1:8f60:3b79 with SMTP id d9443c01a7336-2f1ba173bb2mr78986475ad.24.1796580102604;
        Sun, 06 Dec 2026 10:01:42 -0800 (PST)
Received: from 0001.eml (n058152058253.netvigator.com. [58.152.58.253])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784e04esm37097395ad.9.2026.12.06.10.01.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 10:01:42 -0800 (PST)
From: "Binye Qi (weearc)" <qby19981121@gmail.com>
Date: Mon, 07 Dec 2026 02:00:45 +0800
Subject: [PATCH 1/3] ASoC: amd: Add ACP ACPI flag override for MECHREVO WUJIE
To: Mark Brown <broonie@kernel.org>, Vijendar Mukunda <Vijendar.Mukunda@amd.com>
Cc: Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
 Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org
Message-ID: <179658004571.33712.8669456965523976807.mechrevo-wujie-audio-v1-1@gmail.com>
In-Reply-To: <179658004571.33712.7775028229985749120.mechrevo-wujie-audio-v1-0@gmail.com>
References: <179658004571.33712.7775028229985749120.mechrevo-wujie-audio-v1-0@gmail.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=1519; i=qby19981121@gmail.com;
 h=from:subject:message-id; bh=v698DRmhhROGEPdicTGhksPKmroZnSUVVQba/uy2gSY=;
 b=owEBiQJ2/ZANAwAIAYHYt9gnm0ZDAcsmYgBrFaLTCY+ucTqiw/xxrVB7289aGxflik9QXKwCv
 xXcSQffn+SJAk8EAAEIADkWIQQXHgiXcGtpP/nT/t6B2LfYJ5tGQwUCaxWi0xsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQgdi32CebRkNhBQ/8C+pYZfgmortkGoUbOAyXFV/BNWEWcq2
 +fzLjCMFsF8koAs8zXLxnky2SbReCo2uEkZizyIxEm7DLci7nCQnM7HxOsfZx/Y+xriXowDG0oE
 wwXy7USkf2U66qnHWJT/EEGS4N2vHqaBecBVhGLcXIM6D/826PVzFlwkA1sNfhHl0bDxq1bbAEX
 JfaPKB42tbS0e/jHruDMyM+GDOozFgMP+9LE/2/VvTk0JTCZFAopxXuv33qsGWXrR5ySPcVplYX
 tXokRhDw5gNvAX4bFa9HC7Y8y/3D7PitQMHsw1ec99fax8wXThyHx/dKTIBtVVeBhYJsjMZfqph
 2eOr389coznw5apCJx41yrNkjCPHfz1KrKIslm/YKIWquqP+3JjgYUsbdS+WGnvwF3fgHqVlk+H
 o+idU34GAu+5ofnMQH1UeYkY4pn3BFV18V4uTCBDnUXrD9SpHPQB1AvTWGh0sPR0OtnEFz3+cTg
 2sTgtII/T7YLFmld7gToS86Y9fIAeeRloDP7ZL27QCvs9W45+maptlrZ2AnmaDnzH8f8yFTEhvq
 uEPOYO/gFLw9Amv5bhPockiXpG1hGyqf5PIw2cHLBc4bSsAO5iI+yfUTU4Jg6nBOoD+zbXma47V
 wE1HSmCTXfnBGsUlhxZAPzuENbF4KvqgoNadj3rDPUyTmiNzFUr8=
X-Developer-Key: i=qby19981121@gmail.com; a=openpgp;
 fpr=171E0897706B693FF9D3FEDE81D8B7D8279B4643
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

The MECHREVO WUJIE board U4GPLNAV uses an AMD ACP 7.1
controller with an ES9356 SoundWire codec.

Its firmware reports an acp-audio-config-flag of 0x10,
corresponding to FLAG_AMD_LEGACY_ONLY_DMIC. This prevents
the appropriate SoundWire audio configuration from being
selected.

Add an exact DMI match to the existing ACP ACPI flag
override table so that the SoundWire driver can handle
the device.

During debugging, I examined the ACPI and DMI information
and participated in the analysis of the ACP driver selection
issue. I then tested the proposed override on the affected
hardware and verified SoundWire device enumeration.

ChatGPT (GPT-6.2) was used as a debugging and development
tool to assist with source analysis, interpretation of
diagnostic data, and generation of the code change and
commit message.

Signed-off-by: Binye Qi (weearc) <qby19981121@gmail.com>
---
 sound/soc/amd/acp-config.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/sound/soc/amd/acp-config.c b/sound/soc/amd/acp-config.c
index e2daa196a..d98b0c16a 100644
--- a/sound/soc/amd/acp-config.c
+++ b/sound/soc/amd/acp-config.c
@@ -24,6 +24,12 @@
 static int acp_quirk_data;
 
 static const struct dmi_system_id acp70_acpi_flag_override_table[] = {
+	{
+		.matches = {
+			DMI_EXACT_MATCH(DMI_BOARD_VENDOR, "MECHREVO"),
+			DMI_EXACT_MATCH(DMI_BOARD_NAME, "WUJIE Series-U4GPLNAV"),
+		},
+	},
 	{
 		.matches = {
 			DMI_MATCH(DMI_BOARD_VENDOR, "ASUSTeK COMPUTER INC."),
-- 
2.56.1

