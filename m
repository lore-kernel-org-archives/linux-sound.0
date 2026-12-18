Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797634792;
	b=evUdLnbGY5g93cqL/2pfJDEzWkwdVCgd70I9Uo5aLtw5wft7mH7jtVlTURZvfJTXZ7Z6
	 F/SmFclblXQhGrf+WNTC3qaCRWOE6op3ZdaUZYrPsELUuN5JLk00MZomb37wI6sBhH3DI
	 PUNiXuXuLJ66OdyT6oQPGnkxHCxnwucAApcARIPbW7YUdu2EzfFO+LJ61zg6FgXQojk0g
	 ghzDUIRVFJ13c3lBg5J+bOCTKlUJVnRk4I/xFI1jrkMavlRum5xB+L+NQbNjGCtVKpRFq
	 P6ct7mgm9JxZrBLDxMBMt8tvJazuu/HnknZVAi+UbQQV/VWU4yYhM9BmMqhuBYaiBwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797634792;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ijgWcLPRmTAjouOzXOwIHU1XtLlhwQX4fn4bjvurDlg=;
	b=R+WXRT52pLRCXwCOH6gCL8kk/1MSP56DyFRRm+D6mIrLAJb2j2JRNJJiabLYMJjoVUWn
	 ba91Itgbxsw6kTYlDR35fkVh6FcCwqCnU4Mw2VqT3CD4ey/1hBcnguYWXcJyjQP+hr3+B
	 wBl5RCvkU8W3mCJwgJDzan/FRSx1NJEJtqsPAKRueZkj/J0dD07SszXVOxu9EomPuVUS7
	 6lEfNvlaptVVS17Uja49V98nsuSWoolOyTygYI9pR+OGHQdttNgN4+xbnvRb0+z/2LELY
	 2bSmrNVTNF7QrqTVRDidca1fPwDxo5qbrCVojXzi4paZzfKZkieff2b5T7BEqUc7MxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wBN7U72d;
	arc=none smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96A1F606A32F
	for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 22:59:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96A1F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wBN7U72d
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3bca49451cdso14842081fa.0
        for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 14:59:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797634790; x=1798239590; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ijgWcLPRmTAjouOzXOwIHU1XtLlhwQX4fn4bjvurDlg=;
        b=wBN7U72deo6dEqG5lDCosnRQBcgEMwhFITVmj2StvgPpPCJ9BRBDMzL4d1pweFeQyW
         2VaoHuSYXrqH2A5FvYn7/AOFTmOHmmre+KjyH1jrfVhCoyx7P7f3qzwlEU5Uypahm/u4
         dFB5fFMD7sh+iDDzSsTT4sZQcfOCv6c5hNWolqnZm0dof3boJAWFWTbhP6IwF5/fy0SI
         NvP9iyvX9N4KJQciokFD2cHxXXzTEOkb1Z3LgGVx7nSo/7O/ngRPmOizg01HJx/46sWL
         srq6yCh8v72bvAd97P3TV3qGq+2W1szKS8LbK9+3HgAP7paBJdvlgUVZblenSM7tviux
         8iEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797634790; x=1798239590;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ijgWcLPRmTAjouOzXOwIHU1XtLlhwQX4fn4bjvurDlg=;
        b=oGYFMAExrnqSue7gAChNly/MI/a6Z5ee7qNQJrKqHzlLkNCYWn01muutWPUa8FgMrA
         4nrS57XNWo1f7mcJsoue6YDqZAPsp1uDLcCBHq5js9cIiAIMEHxqE+dErVjLCKlrXKto
         uF7LuTHx0dLUY50nSUjh6QCD06qNeiNxYR2LqGXmCNAk39tOVNLW2b/iEMRUhiFfOmpm
         e7l4ewEXGvCgXb3xisGt1mYmvMrSVNfE2V8Nzgdyp74Tp05IB5oZss+OJv+0h7p008HP
         zmhgS3I4/AS6lwdRm8wQohlp/n4u9f/wWQEsHexged/DTye1RPOG5Q2aEjvvK3bOI+66
         BsJQ==
X-Forwarded-Encrypted: i=1; AL+hErHDjWmsPGGJ2kuMZctg13A1/OawFtjw/3nsiGRI0Lv8kCyjX0QE8s2VkC5oiV5mbT/2xPOcwUZsigKP1A==@vger.kernel.org
X-Gm-Message-State: AB4q+uH4apMaMYBMv/MW4ssBrZFwPRQvZ2LDsPqjICnHWoqLcgWHLGUc
	fd7CLOIejrLbggvB5E68dTH3e1Ci4+2RNP2vGspz5Vu70HUUBlgMTFYA
X-Gm-Gg: AZFdTZe/veb2GzToAAONlcJOcfyMHHzFtFgIoEFNO23JZqpBwsfz3fvwJ7AAYpoik7t
	+jvC+bXvrXn/2HjImJDYZfQVARyyCqhXPPWHObXjl9u/eyB1haHrV01mlQNVe2iBOJ6KSkz2brD
	Td7GBOInzDQSOTh9eUsD8sOVdcMP7+9aV0pSYu0NiZeFD5syUCfuLCX950b2DziD9/hJasjDcoV
	0nVmh6vcz9+6UDP1t7ja7CVkTUqnpOcPZx/HXVIv6kMTiVz+9vX6r2BtzldYhrJM1mt/g0kWYYJ
	bZ8zWOZws+ZVmV5V8MxCO6G+f2EMCwulQ+bJWDdsKRjTmCuyljNDZ4z6FseDqy1xLnPDXE52DoC
	JBqlQ8vnS7pnDg9mRKngX1qIquLx74cBxR3d6Uwd/iNKkXeCjb0eq8GeuyB0WiHSVcPG5C9F9ul
	tquL1KWU5wTNmDUoIo0HKC6KX4uWZoHsgg50KjsvB1i1h/CBbRBXspJA+juLFI22zYf6Rl1EZoC
	B4MGTMO9MLAUZwpny/a9ylZR6JA8TBBvxXgG4vUhZGsRKFeOJCYNQ/fbVS3BczgKJi3xUqDoaqA
	gyf/tD6x/5gbB2RTeXQ3wixAK54CVp57jIaSzHpQhdQzKiWcPUXNLWkuV/DRhL66ir5CcAfVPoo
	6Sw1UuWN8fiLelsYfNpMB53TQ6NRw8WhL4E9phSdQG9Q=
X-Received: by 2002:a05:6512:3b07:b0:5c5:7c50:995 with SMTP id 2adb3069b0e04-5c57c500aafmr97883e87.67.1797634789505;
        Fri, 18 Dec 2026 14:59:49 -0800 (PST)
Received: from VRLab ([91.247.76.18])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm455941fa.22.2026.12.18.14.59.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 14:59:48 -0800 (PST)
From: Heorhii Yakovenko <realbloodik@gmail.com>
To: broonie@kernel.org,
	Vijendar.Mukunda@amd.com
Cc: venkataprasad.potturu@amd.com,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	Heorhii Yakovenko <realbloodik@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ASoC: amd: yc: Add DMI quirk for HP 255R G10
Date: Sat, 19 Dec 2026 00:59:09 +0200
Message-ID: <20261218225909.8647-1-realbloodik@gmail.com>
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

The HP 255R G10 Notebook PC (board name 8D22) has an internal
digital microphone connected to the ACP, but the firmware does not
provide the AcpDmicConnected property, so the DMIC is not enabled
and no capture device is available.

Add a DMI quirk entry for this board to enable the internal
microphone.

Tested on kernel 7.0: the acp6x card is registered and the internal
microphone works.

Cc: stable@vger.kernel.org
Signed-off-by: Heorhii Yakovenko <realbloodik@gmail.com>
---
 sound/soc/amd/yc/acp6x-mach.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/sound/soc/amd/yc/acp6x-mach.c b/sound/soc/amd/yc/acp6x-mach.c
index 13703f6fc..223591806 100644
--- a/sound/soc/amd/yc/acp6x-mach.c
+++ b/sound/soc/amd/yc/acp6x-mach.c
@@ -1026,6 +1026,13 @@ static const struct dmi_system_id yc_acp_quirk_table[] = {
 			DMI_MATCH(DMI_PRODUCT_NAME, "GIGABYTE EAGLE 9MJ"),
 		}
 	},
+	{
+		.driver_data = &acp6x_card,
+		.matches = {
+			DMI_MATCH(DMI_BOARD_VENDOR, "Hewlett-Packard"),
+			DMI_MATCH(DMI_BOARD_NAME, "8D22"),
+		}
+	},
 	{}
 };
 
-- 
2.53.0

