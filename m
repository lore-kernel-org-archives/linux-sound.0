Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823543;
	b=ASSCM3HH/ca5fo/4tBoN3WgIUVFGLwc1wb1YO+R49phXfAUZWtfbp6GLTk6k/5i+dKSf
	 ihbJemCceDpVDbWipvBaWg5zDqOY3YLj4CeoK9ZDkTTGdUEPoDqghqGrxy2w9DY/3+Wvs
	 IXrpHU8WtVb/lwgwsAcG1P/UCs+pnT5zUfLghqIiyePaKhtwMAAIOANXMyjixFnXOXUtr
	 ML5v2/VUPTNWynJhLtLFMNrRD9y12VZ4SfdlERpnYjdrb6tE4iLlAE5EqwML4BXy1fONc
	 2CIxVq/Ew1UMGkqYVpmvXtFkdUTNkdOVkWYwAYShJosJnNe9OL2KjnH28hfiSwbuYww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823543;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=p0Gj9LA0pmRtqZHvHnly/xquIoI4wPmL+/lWRDbE0Sc=;
	b=OW4TyRk4ReBFW9ufoi2KDTv+25wkulLxcYSVV367aQH5HOGq1jQjY115otrpgJpEwdH+
	 s4KDH16rNeP/wJOHwF7a8XsAPSsnHt3FuV36LV2mFAHRmWPtY5fzVBIfDPa53CZYZfX9i
	 qrs/s0ZjVt2bFA6h5/V6udVHCAv72Spmp2kZAeRy3OBkzN8sH5t5+lHvTpTvnX/0Iu/T/
	 Ru4GKli+gNuthEyIRxU22Avygn8DKKXVuJFHcKLT31AjeBvBqjNbTa9OQfJN9+dEN0gh0
	 U2UDdqN46qLmawbokR1EsfBImxvWPeTlLgLbZpFrjRca1DQICoOJWGuuBLpUgk3Rrog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f03+CEMd;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17B8E606A31D
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 13:39:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17B8E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f03+CEMd
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386ab9ab619so1558208eec.1
        for <linux-sound@vger.kernel.org>; Wed, 09 Dec 2026 05:39:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823542; x=1797428342; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p0Gj9LA0pmRtqZHvHnly/xquIoI4wPmL+/lWRDbE0Sc=;
        b=f03+CEMdSuC2cGJ6sTzRWbHKwlB3yVK0vldInUxf3PHiN4WlZLxeoJOfvyaE3r4G8Z
         9B8gSFoadqfxDFTGFEhcJUGBQ9sE3jlQPYvYA9X6gct2z+W/bHibkzGuzWU+S/Zb9RLh
         WQ3QEQ1VQmcW9wAdEsQgy8Q2agsGtqOR9t5u6T0XZbQxWet6UWSiSS3cJG9+WZHaclUa
         svo8pccw0cW5bvaKdw0vjiSXalP7RKv/ZIsn+OQgLurtsNK0AFAZ3+lfwM/VOxZe4yZW
         MebFkjGVGWnuaZW925IgrMWJ3u8OV3ye7LJ/7WdSIR8QmKrbn6Iw46TcKMAh4yLyxDbS
         nIzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823542; x=1797428342;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p0Gj9LA0pmRtqZHvHnly/xquIoI4wPmL+/lWRDbE0Sc=;
        b=iBBD9G1JvDJlmWIsEE/8XqarkuuwUYYnM/b6g0HPwqPS5LDorWrv7UPHWb3nSgbj82
         rTF5Hn7xvoT+IsAGH9O/QzeE38uTbR3Qqtyn7twt0+AkbeHccAQEnfzCpvEk/Wi1L09r
         zdmTnpYwB9jin3wU4fVpjCby6v2j5wKCWasqloAy1OAA56qUpteL+R+JCe2ZTcNBIZec
         dGjW203YmLWN1rJcHe68o1o3ICIUqf2tahp+GqVe69p8kNCm63So9zyigKIypl8zuJBt
         JXOkXZKZX2MchCCr9kk59El9MymmTw7ZcX0cPxsk5sYx1q3wf9dY/fERyeBYDBEQFm7X
         BlQQ==
X-Forwarded-Encrypted: i=1; AL+hErFxS8X56GAXWaSksPgEjXxFkVjWZ0IQATdSUyxZo/06ye9xgyqAF1cSqJzksnFkVrE1mjLa5uF4opVyNg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEJvSIaG9BrmDlOmosxr7kBeU+i8zUwkwWyTaShRZYxeZMEpkJX
	UvhMa+zuOUXX3JLM159pY4bEUAKh/xSNeM7x2Gs2CnI5Eq6RHOxo3CbX
X-Gm-Gg: AZFdTZepDykxcOcvtdD3EsPosPPKq/wMzSz7xEoPLhuURAm3HcutcH5zJj99cuNolys
	OGweVdNT2DTYbRj0NvRfx/EY7JeygF42cWIbseh5xZt/g03qjyrCzdcj1ofoWfztod3q26gCJaL
	ARABAuTrwJTNkdXdGxE/NP5pir6HRIOn/dPbNDaWUs7+a4Mv1oaeiuAmFKLdWYHwLQ11HP5Vlfl
	iRqew0Grb6+DSOV3Q47/lTbmXCli7UEUTWaae0MNbkjHmnlKwaa8F1Ia4NojqPTwcZ+6EMpppl2
	qHJB+VcmAfSir4sjXu8AIkvEqWXO72i+5Ec4ZArzzI5+m29DLBPhRZpBxxuHeM3pL1bdTCfu+dm
	0YMhYHIfHWN/HzmJ8wwyUhsmsugJkotLzAJ3GA0NdJ1wcIuqdYjWtirunceKSxjZoR4JmiZwAOC
	jKQ1X7jSctgwBWZiA8ieMRGAFXP+g+QrDj/25/cnGXQaJ/san3GsZrUUpKllWS7LX9F0sv/izcY
	XZAB+hwpdQd9no4B69kdQaoCoHVBHGDD/S/3S80FbAkpG+8yjkj3JpFYjjdzx2WqqLQIl/A/TKF
	BVFiE88EUN1TkdFcsUP3XSC5vAr7wzkKXYSZvFeyMNANF2ZJlaEmfEfjYsicI2iyQ8JXSvMkJNJ
	QIrPZbJ2Kw3h8e/o9Q21ItXxV0iJEU+iZELg6MDkEvnd29pPdaPDx6AkDZeO9WGuvRUljffXfTW
	Br
X-Received: by 2002:a05:7300:8a9f:b0:386:548e:e533 with SMTP id 5a478bee46e88-389bc354d6fmr2252963eec.18.1796823541957;
        Wed, 09 Dec 2026 05:39:01 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:ac50:3303:1047:e03c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm19051573eec.3.2026.12.09.05.38.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 05:39:01 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Shengjiu Wang <shengjiu.wang@nxp.com>,
	Xiubo Li <Xiubo.Lee@gmail.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Shengjiu Wang <shengjiu.wang@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Nicolin Chen <nicoleotsuka@gmail.com>,
	Viorel Suman <viorel.suman@nxp.com>,
	Chancel Liu <chancel.liu@nxp.com>,
	linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v3 0/6] ASoC: fsl_micfil: Fix runtime PM and resource handling
Date: Wed,  9 Dec 2026 20:38:45 +0700
Message-Id: <20261209133851.1244-1-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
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

From: bui duc phuc <phucduc.bui@gmail.com>

Hi all,

Fix several runtime PM and clock handling issues in the
MICFIL driver, simplify probe error handling, and improve
error handling in IRQ handlers.

Link v2:
https://lore.kernel.org/all/20261208111208.58926-1-phucduc.bui@gmail.com/
Changes since v2:
 - Hold a runtime PM reference in the IRQ handlers instead of checking
   regmap_read() return values, as suggested by Mark Brown.
 - Updated the Fixes tags based on Sashiko's review.

Link v1: 
https://lore.kernel.org/all/20261207114143.491580-1-phucduc.bui@gmail.com/
Changes since v1:
 - Updated the Fixes tags based on Sashiko's review.
 - Checked all volatile register reads in interrupt handlers.

Compile-tested only.

Best regards,
Phuc

bui duc phuc (6):
  ASoC: fsl_micfil: Fix regmap stuck in cache-only mode without runtime
    PM
  ASoC: fsl_micfil: Fix clock leak on probe error path
  ASoC: fsl_micfil: Fix clock leak on remove with CONFIG_PM=n
  ASoC: fsl_micfil: Simplify probe error handling
  ASoC: fsl_micfil: Use devm_pm_runtime_enable()
  ASoC: fsl_micfil: Hold a runtime PM reference in IRQ handlers

 sound/soc/fsl/fsl_micfil.c | 119 +++++++++++++++++++++----------------
 1 file changed, 69 insertions(+), 50 deletions(-)

-- 
2.43.0

