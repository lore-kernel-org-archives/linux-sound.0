Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798386091;
	b=YW5WYsWIQqG6k6Vm0cgGw9t3grX5xV34FnYB0GsarSFhO+/Gwgs1/Qq8bV5vU7d6u80U
	 i2qWU61JBOL3aD1fpRW7vkRG3GaiS/qYwcIJdEJNYXUZcJFzA9pr6Do0cnvvI3zXh41Ct
	 djR+AXCl0EQZvs4rE0dDV1j+MR3YbpzH02dI9cGf8AIfxvgAZeGYh1ciFX14cahK/k68f
	 ni4mpH1fH52x++7sRq4/bnd/lJIOSkpBARAHh9CyZij2+v72HW4IYPT1L3PoOywz2Clab
	 dnbgyvM9EPjbribH6dnL6pUQnnhwFKeffzukX9I1iVG+T/4fTs24Yu4v6HNM9qCcL3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798386091;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bpSlc9+mraOLTKSGBkYqAVU+7/+1MB1xcEuBFFNsARk=;
	b=3yEHQfcVDXmGzdrZAcMrCIaEcZ8utzEv/8vbl+q62QZRZwcMR/zGVTT1rYDKWSLbMaWU
	 Ykx0w05FHnVzSDi/+yFxXbG7M9ZZwDqv+6/atWbsEtcrGuwHvi8t1T0CsXBhYS/JHQ4Rg
	 HJfTmEkNgnmT0IVumZGgYP/U2bX9wuq4PmeHWgL6135E6Gr7yu5KhCIEXKPyu6mDTN5T0
	 WISK6NQzpsOi9TIHUlAn6h88Mlv8TDJZhHHZHX920SFJfUltsx+VEUH56XPFPez2kCwDa
	 dFDkd91qpIBbwgw3pav9F7NPvCw5eSAazwJlKTQtPNWL41BPgnxkZVrKy5pM4AFGlUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="QyUMfr4/";
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE26F606A31A
	for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 15:41:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE26F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QyUMfr4/
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5ffcf1681so6044347c88.1
        for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 07:41:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798386090; x=1798990890; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bpSlc9+mraOLTKSGBkYqAVU+7/+1MB1xcEuBFFNsARk=;
        b=QyUMfr4/5avZ8xYMsT3n5eRWDbug+UvcsuD/pbhfaA4hwqQG0mr2i8GN1UBVXjWz0U
         pA/mwqu7Z6418uNWTkIDPLWhK+NpMk+pFpQb0pdZXhYoYTaoGf9XC/nu55OzPxvQ5Fy0
         1DKn8t5Zls09C6usQC+n4yeQaooPEEjuc5YxZ5noPj7G5/gMkI7O32s5y2q7E/4qoxvg
         HOG64Uq0CIYkTsVP+UOFSAgcDgEihY5zxuCqnBvbVw0DycDDFFrBWHs50IcZwRZrwepJ
         f3r5b9SjR7TWQKs62443RHZOamctQp9Osx9dsDiTrapf81/EU9XNzcHc35s+0nSSteNc
         vCDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798386090; x=1798990890;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bpSlc9+mraOLTKSGBkYqAVU+7/+1MB1xcEuBFFNsARk=;
        b=a7vV54svF2hwp3wCCemid7HPov8Im88C6KE39sgyH2+ipuf3kW1FPQH47OyuLUUj5N
         w0FWayn5KngjfzZwaSiMjiK8rGe2QD3WVj77ZuHMLlO1VKriKTHfQz3xzZhFWIQeK4O5
         qaPRbc3OKl2EIG9UkxQCldBdMIZDL3laU9APrglu9dWk0F7ie4iS/yjTVRbAdWfYzSLe
         GPO99RV6LmZp4RTN4RVYF0VMgWdmGN/4J+V3oEsrvk6KkFt0a/YPeCwGNtiFgTdLylOY
         Mff7heEegHaLrNaYeX6QyCppIhj6gVluCz1o0WgMal6lY0C3ATPKhMUQOsZgo2cYS4bc
         blAQ==
X-Forwarded-Encrypted: i=1; AL+hErGWCteUZXAef5Vg1MM/RgT/V3yUog8htUTu3lS4LHnSmsf0oNBi0hYoeBJGrN9rU04Z8V65GPZLiQWVMQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEkyITdktb3efSHBshbEV2fdHf/Kan/HHSYutSHpCmpYNVZUOnO
	RPWaS0jD6VtBty0hu40o2qRVKHX3LBx5MMf/yc1Argu5/OTFounvMAXj
X-Gm-Gg: AZFdTZfgc1FDN8GQFpJA7DgTc9XKmw8IeeodP2tEpcJMo7x8qHWEMj+gLQwZJppi6iM
	l4/hJOGoPQFCt87Eom+gqVcTefttYJDqRVE2hi/XLhaOJJm4Gj2zyTWVAeJhizbqkEztrV0QJ/m
	sVJx4iGwYiySvmutUMHL+7BN4oJuAOTU+x0UKfnbEiedmIa6LVOg5JELCsdAic7zo5PyhHVFRsN
	BGr1hTBYofDytp1Q9/VMDQB77vfZvoplq5t4LQFPtSvBApLet0GprC+wtTibWJ+ICmqjWruhpVu
	g2fQ9QXQnBUiqnmoiEagogEm2Jg5pteYi7AoYT0i+QJBqFz2N/I6Max8yKCPCXiOVi4g7JnsCjM
	EF6d67tzDUJy0OL5C+Q7LR25vkhMixufAl7oW7dPZWepKA0ALkP4RkblyQYDSalL/I1fdyILHPK
	OHSMI1mSKnLMaRx8M6BkcxWbrEQNG0b2wTRzeASBCG2WEYai50p6WshG50db6D1Fir7YjCMW78c
	jbdf5XaLuAswIBFV6oZMXAqoccIawtTjxRp3ijjPwwgpDK/R7ZV+KG0HnSlYU1UY7YILPUSr4fS
	bXvAhy03Lgb1mKT3bOGBh0YMjz7ODqGwG1+Dvx/pl/vlCLqd9OUKq1Tx/w==
X-Received: by 2002:a05:701a:6956:10b0:1c2:ea20:e51 with SMTP id a92af1059eb24-1c9b8376324mr16593149c88.8.1798386089616;
        Sun, 27 Dec 2026 07:41:29 -0800 (PST)
Received: from arch ([2401:4900:1f3d:dd39:ece9:338e:8217:b18b])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm75128926c88.14.2026.12.27.07.41.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 07:41:29 -0800 (PST)
From: Raunak Singh <raunak1234singh827@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Vijendar Mukunda <Vijendar.Mukunda@amd.com>
Cc: Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	Raunak Singh <raunak1234singh827@gmail.com>
Subject: [PATCH] ASoC: amd: yc: Add DMI quirk for HP Laptop 15-fc1xxx
Date: Sun, 27 Dec 2026 21:11:14 +0530
Message-ID: <20261227154114.170962-1-raunak1234singh827@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Enable internal mic on HP Laptop 15-fc1xxx.

Signed-off-by: Raunak Singh <raunak1234singh827@gmail.com>
---
 sound/soc/amd/yc/acp6x-mach.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/sound/soc/amd/yc/acp6x-mach.c b/sound/soc/amd/yc/acp6x-mach.c
index 13703f6fc..e3317e5f8 100644
--- a/sound/soc/amd/yc/acp6x-mach.c
+++ b/sound/soc/amd/yc/acp6x-mach.c
@@ -79,6 +79,13 @@ static const struct dmi_system_id yc_acp_quirk_table[] = {
 			DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
 			DMI_MATCH(DMI_PRODUCT_NAME, "HP Laptop 15-fc0xxx"),
 		}
+	},
+		{
+		.driver_data = &acp6x_card,
+		.matches = {
+			DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "HP Laptop 15-fc1xxx"),
+		}
 	},
 	{
 		.driver_data = &acp6x_card,
-- 
2.56.1

