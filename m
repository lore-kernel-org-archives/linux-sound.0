Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217826;
	b=xHumqUnVU38RdtrCw3I0AtipMLaQ9yaTWp/NBhQCToIbyRBua/IK8AkZo1k3IdWGbVeQ
	 M4tTQATFRfI6rMBZkwgTUFCxZ3N4GFHkKY9tx+mZeRrYROHw0tHm61rNId42ht3Kpv0hj
	 VkDUyGdtxf/U1XbQl3db6KU5RbCHBmOEG2LxKLe1clCIYYfyM83dkxR9peJCmmXhYXIW/
	 JE3nToVPw5Fg9vZvkvdBHK8ezZrO1rkadpThdQQaR7UEKhCZuwosAY275eHxfr9A5tuSt
	 euOcY8IDj3dgkoO1dSfA0G9ezCMkgwCPIG9xvW/eCB4FfsbrPMNKAnm04O8MSqRJt+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5E2fdtErvqscOJFZLSWcQ2IobpWNyo0TGCr/6yXPQ3E=;
	b=WhJKmto8qsnR9N9S4q1T358PFshIzORqN1H6xq0x/taNlSBCkINioKOuK/7Hiv3oumLD
	 hmMLsiRshdnYO1YMOamwh5+iYu2LjAP6dj65KMnGFNBpcd1YSonv6H37AFhc4pq9lM43u
	 Bpu3IMRD6lQw8V11gbaIRkx4qkIz8YAlJNDf+BqBJRnWrR3CJ1EefD0FYe9GuDMJMT6zs
	 tTjbwY0h0S4TXZ2EVpvK2jIK6DEpgqqxlxMrSIbgW/DGWBS0rvhdWeO8LlmKTcoVo/KNQ
	 wcSkcnKX0nUlgIQyVUvPLwj5jxb8LDd1to6ib9+Im1EHOEKi82SEiFV/c+PRVb6rpYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q2f44UKh;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38432606A337
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 13:23:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38432606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q2f44UKh
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b589050416so6548166c88.0
        for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 05:23:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796217825; x=1796822625; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5E2fdtErvqscOJFZLSWcQ2IobpWNyo0TGCr/6yXPQ3E=;
        b=Q2f44UKhIkPSRyap+CFrMH9WO2Ouq9NUNSq8m2olwzj5Alssa8zPKel2m5FCs+lDEh
         oYq5zS0N69LNKY8OOKnU+OzTRXPx6uPFvg0m4+Wsl5YvXlaLpBdCOhiyCm8Fz3zcAh6M
         53FEWj66mBlA+y63XZVPzUPrXO92rT0EDSr3SIMENMlKvWYwEpUd9mxEdn8iXiUw1G69
         QnnKqbRBPcc1g19Um95j/yQlHamz9XlvxsxIUzupWg/L9CEuj5yq20mc5p7aHEAc3B4o
         oFSLmbuLSAVFNtn5b/NwJ61umvvBHGeiZEaXxbog5TUHd1yqEvX+oMxCkBpnHwF0Yjz7
         UtKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796217825; x=1796822625;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5E2fdtErvqscOJFZLSWcQ2IobpWNyo0TGCr/6yXPQ3E=;
        b=vJbttp+9zSocep46ts4uEOiU9Z0OJi3ALaAQ9WQuxBtO5slBZacqpnaHuJs1UhLmYT
         8pTNr2WHUZZ/e9p5vk2kABr12Gw6k7u0r7QL1C3eq2qBCtR76sjU3FnSiRHGVhnaBTQk
         tjdXqaoE7+Srf2xtrw+UD+p3ecSB/UQIWSVFeT+ztriLHyTxqI98fbs2iLSTMetMRbjP
         4z1AoUJuzR9l1VmE9SSQaVxAGN6Kmy921nscV7roVxRs06dO48FxnwSHc4zeqniZrU3h
         Onb5KlPFAzC5IUA81qHDk9Hra0YYcn2nwrhL+L9HQfxMO2ArDDblZp0D8rDtjmVnTg9x
         e51A==
X-Forwarded-Encrypted: i=1; AL+hErH5e4qnjPgnZUhPuxZ0ncUE24H6PRM06XYQr3fPj5k0p6Pn2p7VFRToVfKBEP7gqbVPLUEOyXanSEPlHg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+JzWcWtzNosobPXl2xG5UrrbJ/mOzrRe1mQwqJr2aGOwKi0McG
	oybEUo+19DVPD02Q7GkQSjy+dX+AOKqu52SvTD0zsYr3pg+5oSRVySh0
X-Gm-Gg: AZFdTZeJmnmFkXTNHnHYDI6gI34fvKINLFsZF8Clb0ASd7LU5lHEa67oKT8qNZCA4Vo
	hIipu2U8vIgSt3ebC0OHy5TtZRC9JMtoF7TNnWbcyDNkDCCYbR3yy4zFpg+yXBjAaiyw8e5GTGS
	tGSdN6SRZkDiuPcXGMcMSH3BuFXTYmy7VSVU7/sSo6H2OfifvuHQZPkymNDhNgvYr7f0sFi4Q13
	sV6VlWfom01RbLe/OlwzitM5oSy9tFjiU8vN7F2BkQ1DdGuVgzhVRKIMvAxzgPRGzvNoTorGptF
	TB2i4/N4Cofwt0sCpHnxlMQ427ijCA7HVnJm2IXGn0xTMA9U6evI0k0ucElySU8ImZeNtFvvk2V
	84Y9euInYHpR1ZTU9sEFSMzVzPQKEdVSfh8cpydy88aDsNwHflT6qhwwjg/6GNhM+ILsyoMx0Km
	7jFaNYp9DVbgMJPCQxjxUsJc9sLiQ/ildxRvRg4oNG6EUZbDlCOzF2ipVYkqM/in1OMYzM+j4rm
	RWRPWww2lXYiMJID14v1DujjSez07BKEcML7U5hqpePxcU43lPc15IIbq/7afc7yu6aZcgt4vcd
	YmQGNuFlftkv3KfYxqtAVHK46v5yXeOPoFRaMJDr19BI2MLsxmQu
X-Received: by 2002:a05:701b:2091:10b0:1b2:366a:e7d1 with SMTP id a92af1059eb24-1b556912a4bmr43745538c88.32.1796217824984;
        Wed, 02 Dec 2026 05:23:44 -0800 (PST)
Received: from localhost.localdomain ([103.177.252.234])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556840494sm93292870c88.12.2026.12.02.05.23.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:23:44 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: cix-kernel-upstream@cixtech.com,
	fugang.duan@cixtech.com,
	gary.yang@cixtech.com,
	perex@perex.cz,
	tiwai@suse.de
Cc: linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>
Subject: [PATCH] ALSA: hda: cix-ipbloq: Fix shortname truncation warning
Date: Wed,  2 Dec 2026 13:22:27 +0000
Message-ID: <20261202132227.2781-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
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

The shortname truncation check uses '>' instead of '>='.

When the source string length exactly matches the destination
buffer size, strscpy() truncates the string, but the warning
is not printed.

Use '>=' to correctly detect this truncation case.

Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
---
 sound/hda/controllers/cix-ipbloq.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/hda/controllers/cix-ipbloq.c b/sound/hda/controllers/cix-ipbloq.c
index f73d6216bce3..2deaba95591f 100644
--- a/sound/hda/controllers/cix-ipbloq.c
+++ b/sound/hda/controllers/cix-ipbloq.c
@@ -163,7 +163,7 @@ static int cix_ipbloq_hda_init(struct cix_ipbloq_hda *hda,
 	sname = of_get_property(pdev->dev.of_node, "model", NULL);
 	if (!sname)
 		sname = drv_name;
-	if (strlen(sname) > sizeof(card->shortname))
+	if (strlen(sname) >= sizeof(card->shortname))
 		dev_dbg(card->dev, "truncating shortname for card\n");
 	strscpy(card->shortname, sname, sizeof(card->shortname));
 
-- 
2.55.0

