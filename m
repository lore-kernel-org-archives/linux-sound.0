Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798651166;
	b=AbyuvH5CBWWomaffYWwYIFn6zXPv0jSOB16Mn49i6/CvhqsuB2rnpzcwucD0UUDKLEBv
	 xLKA/jl+dCid0GzWzjcir/GKTlVQ70wTYvjaxfQhqh3LIa6DEVz0j70QzmMQq6YrfqVYa
	 P0/r5VVydZjlKPJPAdC2EiqaPnddtpSUba+F+LOA1YE5Ln1QeozuCa5mQ1/W9lC3+nVYR
	 m4TR/KNINUcS16hP3dJyENcX9j6qcQB9zAk3AFHP0e86pK9qpKDacwDDFP+UjzL8pMIkc
	 92qFGxA1vSXoO8Al9LDGWb4NjifialLIEkL/6oQVAw4cNp2NcRPpSIj521Gtdi60NDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798651166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SfsCxa878ivAbzYliMbcMRbFphXbS9gq040U63ywqFM=;
	b=MyHzPlZwMfBDE6RNlyMOh71g56fwMgkE5koPQ6ZOR7nAr1pV2YChagqgLrr5UMhMsu8i
	 Yn0XF26A3Eddq0sRTczaTsEnSeNzQCWbYs6N+nJozxdegtuWwHIRd5lZwM4z6PWbl4HmB
	 bs2zW04WvuNr6V/1nOsp4wzJzXLt/qnJ1okIQo8UrkAfNvvdelFDJlfgfzM6E64GMpjQv
	 1NYxX5vc6Z3WLceZxzzm5/1sFKQsydVtu13ePxZBjO20trwIek49RwGNrD345++QFqa7U
	 UyojRGvvDghAYqdE4Ntm0V71kodVYwO9vFAjbCu5fe8JI6S3v9c6XhwG740fNmkUdhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W4GRqsoz;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B94F9606A683
	for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 17:19:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B94F9606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W4GRqsoz
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f7a4fad4a4so40936595ad.1
        for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 09:19:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798651165; x=1799255965; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SfsCxa878ivAbzYliMbcMRbFphXbS9gq040U63ywqFM=;
        b=W4GRqsozCYMJb6ZRmvVgKstAKTFYTtJX3QPTfcCaZULJmNfXvlIt6ANP1kVGyJYFqV
         DZkeVVOwqVLR3teTu7Zp28GsJDwH0z4ZGNQTZ6DmhIChjwL7s1fuuvWqqDQjdPC+t6/L
         5KEii97e7PTm+XG21XkFLq69AZZPpJqFcEgIeyR7ITmHAh2WmXWpUfKw5viXr4lwfCUX
         BiP8rMI2Ea/380D5qXtSYD/aOXRo6yeX/wdnsK+N1kf1XPgq7IOA+iPKvF09x59u1TVF
         OS1Z96PtMzLB50sXpQNBwASRpRwgc3MmbUh2lCyMuoiP/l/LAJX1uEwb3tZB2BN6U0i8
         4muA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798651165; x=1799255965;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SfsCxa878ivAbzYliMbcMRbFphXbS9gq040U63ywqFM=;
        b=j9mgLSRy7GhdMeK67X/otRn/EtVnDMybDkRC5Zw2QT6BAAxTNINBxPbFzolBemfy44
         M7EIm7x4C/8xsRY5Nc5nf0pEWfJGXekwcIIRqvlyiSVhNJTyRZJP+7IrkH0FunnlP6z2
         /RRq3HWqEN3M1x1uekNwYjxIgjhR6YZOh+uHcr+WtBkQSXJJLkBRgcVQx9QgJhvE4Xkg
         CEKsHxfNMEwDTtVsqS1UoD0E+baam6ThDUlMLWZ2D2eKUDm3tFtxC4yqHUv/3QIy4Yjb
         8jVaOlEkKrUl6XfjrGQUrmzssKf/FxIEKHwohtfPfzwa5TLhaXRc4+AUnh5mgeSaXJXw
         kBPg==
X-Forwarded-Encrypted: i=1; AL+hErFAx5KnBdyPBGLb6whltG+ilYB6s+3yEarhZbrPS3O2uE9fh7/OxpckTbZUcIrZP9REDt+z1fkL2IiJRw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFQ6F0JzVzOQyAMxNdIk5CKoXIIZ4iJV37oCS4AKSw8ZVd9pFwF
	apM9L9D3wPOT7H80/jjcSyr14plgM7J3jv1nsBQH3GGh5OOT2DuRHQb7
X-Gm-Gg: AZFdTZf40VZ3pP/s0Hu54ZPVA0D3xH2FrKtbAis/jfuWC1zhg8t0B2MO1jl2Hc/N401
	JL9VMaPx8FgQrwgw4VH0k8Uax1VoJPTZ8YOdzFURSqKcu1jaWfpAkV86J/1Fu7Agt3iGq3CJAff
	jKzt20QR4SheIGknZUyAloKZ2nCJsF0Rlpv25hBjO7TJdeeeywQ2PkLWwuJnaIf7yfjJqRmlrSe
	gbsQ7wQyQfCO+jfpxDGRQHUiI5gtLQ9gNz9/nK93cN9q6fltSh/q/le4N2HY9QpOYDwNSS6jWlj
	2q6yvBYqX+HtzeqobXLwD4xXKc7RpEEsEQS0iqPB8nTBLzvwdEAJWxJJa8JA074rKBQu2Pa+ALy
	hzQgePXO3FNf12ylPe3FVX9D17cdzfOcIdoe8KbiFXJKcbK72D2VvuUMpx8Y9WaoRLTSwwsu4Gj
	UVjvnml6pItwO8BbDeF1PODukaayVHxuWw6H/i1SRB6dxHqwqEe+KH4Ftfh5ncC/P4yM4qOV7eD
	TLIGKEHjyFDVV1kkr/Uz12QhJnK0zEbMpvmZvESFqEqAVv1/69BaewNPWfIcMcMGBv69Qp5liEa
	jZSuXG47NRLom+vsJ7jk220bI3KICV8uUEmunYOrAgvaHE/2+ww3GFrqqbjPg0aMXq8gxNV2uSI
	p3YH3H3tiAojXPJasITW63SM2U4aj98ICCt863LpM7g+cfLUz
X-Received: by 2002:a17:903:2acd:b0:2f8:8b37:5190 with SMTP id d9443c01a7336-2f88b37522dmr6573065ad.2.1798651164963;
        Wed, 30 Dec 2026 09:19:24 -0800 (PST)
Received: from inan-pc.www.tendawifi.com ([27.124.71.8])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f598647f55sm225205595ad.72.2026.12.30.09.19.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 09:19:24 -0800 (PST)
From: Inan Ahammad <user.grinch@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Vijendar Mukunda <Vijendar.Mukunda@amd.com>,
	Liam Girdwood <lgirdwood@gmail.com>
Cc: Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Inan Ahammad <user.grinch@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ASoC: amd: acp-config: Add DMI override for ASUS Vivobook S16 M5650GA
Date: Wed, 30 Dec 2026 23:17:20 +0600
Message-ID: <20261230171720.12144-1-user.grinch@gmail.com>
X-Mailer: git-send-email 2.98.0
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

The ASUS Vivobook S16 M5650GA (ACP rev 0x70, BIOS M5650GA.315) reports
acp-audio-config-flag as 0x10 (FLAG_AMD_LEGACY_ONLY_DMIC) in ACPI,
causing snd_acp_pci to bind instead of snd_pci_ps and breaking internal
audio.

Add a DMI entry to acp70_acpi_flag_override_table to override the flag
to 0 so snd_pci_ps handles the device.

Tested on an M5650GA with CONFIG_ACPI_TABLE_UPGRADE disabled; both
speakers and the internal mic work.

Cc: stable@vger.kernel.org
Signed-off-by: Inan Ahammad <user.grinch@gmail.com>
---
 sound/soc/amd/acp-config.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/sound/soc/amd/acp-config.c b/sound/soc/amd/acp-config.c
index 1db71d575..a061a8461 100644
--- a/sound/soc/amd/acp-config.c
+++ b/sound/soc/amd/acp-config.c
@@ -202,6 +202,13 @@ static const struct dmi_system_id acp70_acpi_flag_override_table[] = {
 			DMI_MATCH(DMI_PRODUCT_NAME, "Claw A8 BZ2EM"),
 		},
 	},
+	{
+		/* ASUS Vivobook S16 M5650GA */
+		.matches = {
+			DMI_MATCH(DMI_BOARD_VENDOR, "ASUSTeK COMPUTER INC."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Vivobook S16 M5650GA"),
+		},
+	},
 	{}
 };
 
-- 
2.98.0

