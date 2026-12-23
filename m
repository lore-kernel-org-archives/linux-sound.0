Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798024383;
	b=0X88q/aX5ZHSuYuP3TmD02he8vQm6EyNH25rY3FQ+cajXUPy27DywoGi1XP+LjQw932C
	 hzuGFGz55o5eOaLWAkyqROzsEZnO+dXmcxwk1gxrBIpG+x9bCE9n8fway0yMesqy9Vfws
	 5ocAZaoH452CDBg/Qt/Zmestc1BDrJpefVop+iOASNwthlIRR3ZQamjTnEV+WcDTLEu6k
	 vaRFb1YZMlQwgCPn7Aqm1Yx52KPuO5ooZK/4LNOKfnRI0e/1khV3GIB6V3LM+W55akCid
	 c7xaowBkII+me4dUK2dPuvpb8T94eyvTxrveTs7alvevsiWqMg/RXg0TMXs+Co+gwnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798024383;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wuh6noAJryY66OCvEUrS42rvH7cgAxR5ZKDyCbU7ADk=;
	b=gpBYWQWgGCLzuzdS7wgw9WDj1OHRWFpAAa4ESv6JSTKoy9ZWPUFMPfq9caPtTc/fDrVp
	 gLQIn7v7Le9DJcdLRr/cb757rbktwNbJGZJrmifM0Fsi3nYM6hDEEoWpUggl1LYvHdFWy
	 fwvYswTsHymvQor8yAmUUHBTtEZWEEL8RAmtRom92xPEvI+p+Zh13z0dLQ7lPV2Qgt/tL
	 A+lpkFnUeplQV0LnxpnTXbP6EFS+qMCeodFDp4pgCy+Q0Kx1NDqpPKlmPVGck5wOCtZVy
	 n2JBUvWC1L6Pl8fQ+VibKJEDNyfZR/ZR3A0+IK3h0Rxj6oOTahLlE+sCzivVv1XDG7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zZ9G6ZUi;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C0C0606A31A
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 11:13:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C0C0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zZ9G6ZUi
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38adbe81e8dso2138745eec.1
        for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 03:13:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798024382; x=1798629182; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wuh6noAJryY66OCvEUrS42rvH7cgAxR5ZKDyCbU7ADk=;
        b=zZ9G6ZUipeog41zDJ9bdsD8OXfqwWCrZfudz0W8TBpn9OpJVRimPUUxSdfQmAOXiPO
         uzBOF4PkBrlZkwfND47r3IysIyedxsQjIrViVKp8766YjtUa1hIxPEWZQ0RDPXaQWc8k
         g4Xrv95RwreIYmG5Vv3iqhvcMOLxn6ODRoq7Uae1szsElI9RYJ+ASM5SgWra8t2gPzXQ
         WA9mrDV9sWjakBjNbQLWcQ/Dfjnu7RT+v5MsqUVxF17hOMga4jGS35FCeDGT8E+GhPSJ
         evkaAETVfev01qOVz09zzIDkG+BHJoD+ldID7s+Jauvns7PdeLxoL+CugVFaJ+fFJD0f
         tTWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798024382; x=1798629182;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wuh6noAJryY66OCvEUrS42rvH7cgAxR5ZKDyCbU7ADk=;
        b=UN3fxX/vGk6AUBmON4Sh+augVrGxTYcWgjTEgHk4bcAtmI3HxLyMIOkQW8bu6VXVIn
         JHUXVclf3PQAHM92VzoeYvGTu3HvY9m/FtJ54rl86VJ/NnUnanECh5OJMi4FPVt47yRG
         vvLWRSxP+oBmzCq6vdEJTJTzfieFCaH/K0A6H+MPtydVnNWuCeUbCUfl+ypVRFymbSUC
         NCR7tKA7Lieg7ag8MjRHI3O6x08W+OGujrjoQ1Z/wM/5XbXkDc2ROktCIkvTtQOad44o
         +HTDEP0RzjvNZOWkma9WB1jmgzS2L8rSbeEmrZu6Rmbb5OGF2XYHGGiMDqLnLgveMPLO
         UIsQ==
X-Forwarded-Encrypted: i=1; AL+hErH6pmf9WCkuFkQGb9rPj7VgCCkv2UyxmFwmJeNjQ2nrbmpHr1uHhLGbWbXwc3MXRyhg7N5HDQOIEl1Wiw==@vger.kernel.org
X-Gm-Message-State: AB4q+uG/X0jIq+VF+17i+0yPAH9N+yi8kCiD68BssBiHGovHyA7mNnvF
	0VqmQnXscarT51ZFxlsGwu9bLJfo+7NkB/JJdf3gBD82tjrp9t3GSXc=
X-Gm-Gg: AZFdTZcmEfxIXjKGpB4j6FKp7GsS5SsQuJ1sHj8l+CQ+fqALzKvS+277bs9CLqDAPbB
	zobiy9ZYIWOybujZE9H2lRfOLUe6Bmt1tD4Fd988gsPqei/SriZG5QLh0AsJoDJ4V2vUTYg7SQ4
	/EYmT6SmKML3Kl9OL12Z96bgEu/NHm+Bvl2wB55URs6bmSy2OEmNsYdQ1HkLn5/dd+Y39uFr6O8
	eZoTrdn22mor6ZtikXBW6dQNo/jHW1Hl4So52KH85DLY9XrkzVAlYO2ZytygRgFJtn2J/lWF7tn
	WDpRtfFINXsPMmBfG8Uq+e0l6ACwc3wW6sNXpF3l+NyeSKHbpR119oYrmU/bUpc05qesSgCoLKd
	jFnOu8Tj+lIx6+aGCZnJsBktOdP+IxcdhA0pZudtCewFOCKFfWh4aF6QDoPnm1WU9OTDNJfx0gd
	Zc5UQiNRcbnN3+GlOnAsUbstag45W0W6rZV+o/3NzUi913oQLyUF2mBeC8ki81Vh+mXk6U2MWAe
	cO8bTpcCW4acSfG/U2fWLyjpADnL7Jp4YhKN9GDlzGSrydbWz/st7htmms02ZgKs5vd//vfhV3i
	M4OEYYfdLI+rR7X85nfuVfjO0s3wKmnciOuwID1Zcgw2ipxAGJkgbgt0ZQ==
X-Received: by 2002:a05:7300:f692:b0:38a:ac63:84a with SMTP id 5a478bee46e88-38b27881c71mr7222051eec.30.1798024381642;
        Wed, 23 Dec 2026 03:13:01 -0800 (PST)
Received: from dragonforge ([2401:4900:8fc6:d59b:ad81:55e3:4369:2567])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300527sm44424135eec.6.2026.12.23.03.12.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:13:01 -0800 (PST)
From: Freny Kansagra <frenypatel2007@gmail.com>
To: Vijendar.Mukunda@amd.com,
	broonie@kernel.org
Cc: venkataprasad.potturu@amd.com,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org
Subject: [PATCH] ASoC: amd: yc: Add DMI quirk for HP Laptop 15-fc1xxx
Date: Wed, 23 Dec 2026 16:42:40 +0530
Message-ID: <20261223111240.88171-1-frenypatel2007@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The HP Laptop 15-fc1xxx (board name 8CFA) has an internal digital
microphone that is connected to the AMD ACP6x audio co-processor.

Although the firmware does return 1 for _WOV, the AcpDmicConnected
property check does not enable DMIC support. Without a matching DMI
entry the acp6x_probe() returns -ENODEV and no ACP6x capture device
is registered.

Add a board-specific DMI quirk to enable the internal microphone.

DMI information:
  sys_vendor:   HP
  product_name: HP Laptop 15-fc1xxx
  board_vendor: HP
  board_name:   8CFA
  bios_version: F.11

The ACP is PCI 1022:15e2 rev 0x60, subsystem 103c:8cfa.

It has been tested on HP Laptop 15-fc1004AU (AMD Ryzen 5 7535HS)
running Kali Linux 7.3.7+kali.3-amd64. The audio capture works
through ALSA and PipeWire and persists across reboots.

AI (ChatGPT) assisted with diagnostic log analysis and patch preparation.
I identified the missing DMI quirk, reviewed and implemented the
patch fix and then performed the testing.

Signed-off-by: Freny Kansagra <frenypatel2007@gmail.com>
---
 sound/soc/amd/yc/acp6x-mach.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/sound/soc/amd/yc/acp6x-mach.c b/sound/soc/amd/yc/acp6x-mach.c
index 13703f6fc..aed2ed15f 100644
--- a/sound/soc/amd/yc/acp6x-mach.c
+++ b/sound/soc/amd/yc/acp6x-mach.c
@@ -816,6 +816,13 @@ static const struct dmi_system_id yc_acp_quirk_table[] = {
 			DMI_MATCH(DMI_BOARD_NAME, "8BD6"),
 		}
 	},
+	{
+		.driver_data = &acp6x_card,
+		.matches = {
+			DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
+			DMI_MATCH(DMI_BOARD_NAME, "8CFA"),
+		}
+	},
 	{
 		.driver_data = &acp6x_card,
 		.matches = {
-- 
2.53.0

