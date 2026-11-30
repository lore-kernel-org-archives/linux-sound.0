Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796024715;
	b=oojip0mhG8vQ5kcGkQv1wlJY0r9orNBi34By66dw/GbDvH4GENnUzJCLiN9Q/htqokyC
	 do7Qs+yk46a13H5EnAuKp08giyJKoE8Z+4vGDiksD883NJV+vReeyuKpa+qOMuTgHzoqS
	 NmaZ+J6pDhUwJqcLAmvUFHmLYDjPFP7yReaFBbTWJqPk2x16sGbQKs8xrx9IitKoCsdgy
	 Fp+C9TYnUkrb6iUZnbjKq8borr3IuOwH8Lrn+u/pYEA3ojvRpSGRs3EyfT7jl1V95xqGS
	 StN/zAKe1RqFcqMi9g6vRzpy77bUTW+c4RCa+hcXkoO4zB/nosgdfnqk/hf8KNAN8ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796024715;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8NRb+nJAEXqLkKWWHK+H3bihTK7+WDW1S50xq7lUSOE=;
	b=JuOsw0PcDU3zhjbxmOT0ziISmCEU71aaQOoHomSVauaSq4RotQoP2rVdAXCkvwuMqJTL
	 Z8sp4dscFCmVwkG5/5trZ6zG49yphpHv3JAHipqMTrBCPsDLe97JU9Edf61OHoKF0SsLI
	 ODTOtUJ3+kId9AczLjUI1K6qV0l+OgrRqZh9qK1WhIOSCUQ7Sv4LFbtQO5L2QnlisI345
	 Z1AfGGjfCpW0h59/yLe4oSuiyvIauDD9p+zXry9yFNQ3NGFowYJspG0kDysAINhzTVzzp
	 1E/o+ZxrgysxXKTbanz8BBWo527qRDUB7FZL3NOd6K+luxgj3HpBYMxmTa6M2BtsCew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zcDVFEhW;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95BE9606A320
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 07:45:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95BE9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zcDVFEhW
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f03f3631b2so50177085ad.2
        for <linux-sound@vger.kernel.org>; Sun, 29 Nov 2026 23:45:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796024715; x=1796629515; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8NRb+nJAEXqLkKWWHK+H3bihTK7+WDW1S50xq7lUSOE=;
        b=zcDVFEhW/bUyDmts9DvwITqKusCFs27ET0TlszZF7zIcc7d9c87aPwXzbkRyQ/WU3U
         ZIrAkHiAaE87ZUQ9ddE91zprRG8JW/Y788zaSZnVYE86WuGbM0Otl+IbRradG5XWkf8I
         Y3ijjHRourUKgQGfUOoNMlU8SgrPI6md0e5s+EX1dyZypqxDPiuS+IqrPmMJzgLfZopf
         q8vnu6Wuwdy5B8yVoGkR0+r9mjGI9NeCrc7HR6DVeFgy9Jna7ZQ82chetjo44vbvn+LJ
         RtAKjWKfxhwrx+xprgxlBdY/8DXn3ba1MnpvFw+ajbuyUCk0olBgtmIWrp+c7gDGXVlQ
         kksQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796024715; x=1796629515;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8NRb+nJAEXqLkKWWHK+H3bihTK7+WDW1S50xq7lUSOE=;
        b=G1rEWR1eHnC92ZNCKNDDGN+hyh3/S8VDpFcsQ1sxDFZIojvUp4V+FbCsGPwzIsawRA
         k68g1ZmZRjMX3uECYZNlnhH4x8le9ylG4CWwSgnbfTm59cNPRD2hsokIj0IqZJh+crRA
         MvTnVQcJWpxYNx9wLJHOiT/lzc+MS+4sizlO86B9srvukA1wVidxSltGKfhP/IS3TIQv
         qeCchOQlSxEWsNNRWQYfx+of/iQOY3DoKIeVyPU9TVmlPEOIXcmUzHO05oDMX+gM+IFG
         vpnr7cqaWbAyIC3Ujgr9eG3jkOpwOFBC8tm9NrvYG8BQ3tPtIL9l4buqDZz4Dfk8UbZR
         8m+w==
X-Forwarded-Encrypted: i=1; AL+hErH2UCuvVwzLVi+WEuofXoAvBawL36EzsAUuP+9dGCAKgVPQ7OaJE7N9WFIw6V2ETYDu3ylHP4OE5yQHeA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9UYf99uBXkvNKKHWw88tAQqPdtKvcYYElV45/MqC+xQ6CgVDhe
	uQP4LYwl0lKToOB34ce4KqZilCT1eITDvl2to8Tqr6imHSnoQBjhn2j7
X-Gm-Gg: AZFdTZdYaZZQwSxOHPP5pqzKCbr7kXb1AudlZzQrZTEriVcB5CxzfdelgKriPpJm1Wl
	P9uKyzjbc/QR6/brhClqz6056urvSBMqVywSoYYlUgRdvmvroYgp0ZnVdxc0Jvj2L2uuvX+nxt4
	36K+4cBsXABA2+yrbHnmn8gNBXaTdC4C9VX0CFWHgJRRyJdtElCnA8CKXxITCjEhyBB+dxsjFCM
	ia0TbPraexAwdO1lij5LJw2qcfwcrP/14gzklnYurrYanvMuQmhYMl+2DEu8sGKBBqjrjFhdpja
	LpdRUm9TrnuHzIY9Tq4dSAI9j8+O1GJdn6IRLCoZJltpa6EriUz1vAWlz4UETKm9+WKqfUHaRAd
	P/VkP2WMM4pMOe0z0ruVSgAxPGrLVVhZE/njTNDV8Vk+wUedvyg3ao6HchBUSOXm7Hw7T+umH39
	m/5NlViB14ndHjNAiewsPZ40dbClGRuWAc+ubPm1sIQh4F88YkY7Rhfqfu6gCG1Kp88VHiR/Mmk
	Ik1+0WWbGv8vsWAOefiVI9zhzDYFbTcQJKJpEb17lzYQqH5xb4bxjxVEVZfBabMkIVi0w4Zo0L1
	xIUeZp8Hcfun/NemvQ9XBbWYnB7xXaLfeJu/yhxUwoFLLEqaD74SmklOgj04nCWVG5CGrPeaV0m
	GQw==
X-Received: by 2002:a17:902:f549:b0:2f0:6a92:7220 with SMTP id d9443c01a7336-2f06a92742amr282754475ad.65.1796024714952;
        Sun, 29 Nov 2026 23:45:14 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad0:1caa::2db:4c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0457fd68dsm149152295ad.39.2026.11.29.23.45.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 23:45:14 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Zhiqi Zhang <zhiqizhangg@gmail.com>
Subject: [PATCH 2/4] ASoC: codecs: wcd937x: check component match allocation
Date: Mon, 30 Nov 2026 15:45:00 +0800
Message-ID: <20261130074502.98224-3-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261130074502.98224-1-zhiqizhangg@gmail.com>
References: <20261130074502.98224-1-zhiqizhangg@gmail.com>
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

component_match_add_release() reports allocation failures by storing an
ERR_PTR in the caller supplied match pointer. The wcd937x helper ignores
that state and can later pass the error pointer to
component_master_add_with_match(), which dereferences match->num.

The failed add also does not take ownership of the phandle reference
passed as compare data, so the current rx or tx node must be released by
the caller.

Check the match pointer after each add, drop the node reference that was
not transferred to the match entry, and return the allocation error.

Fixes: 9be3ec196da4 ("ASoC: codecs: wcd937x: add wcd937x codec driver")
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
---
AI assistance disclosure: I found the bug. Codex modified the code.
I reviewed the change.

Build-tested with ARCH=arm64 allmodconfig object builds.
I did not test on hardware.

 sound/soc/codecs/wcd937x.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/sound/soc/codecs/wcd937x.c b/sound/soc/codecs/wcd937x.c
index b64fc16d50..aef8164301 100644
--- a/sound/soc/codecs/wcd937x.c
+++ b/sound/soc/codecs/wcd937x.c
@@ -2879,6 +2879,7 @@ static int wcd937x_add_slave_components(struct wcd937x_priv *wcd937x,
 					struct component_match **matchptr)
 {
 	struct device_node *np = dev->of_node;
+	int ret;
 
 	wcd937x->rxnode = of_parse_phandle(np, "qcom,rx-device", 0);
 	if (!wcd937x->rxnode) {
@@ -2888,6 +2889,12 @@ static int wcd937x_add_slave_components(struct wcd937x_priv *wcd937x,
 
 	component_match_add_release(dev, matchptr, component_release_of,
 				    component_compare_of, wcd937x->rxnode);
+	if (IS_ERR(*matchptr)) {
+		ret = PTR_ERR(*matchptr);
+		of_node_put(wcd937x->rxnode);
+		wcd937x->rxnode = NULL;
+		return ret;
+	}
 
 	wcd937x->txnode = of_parse_phandle(np, "qcom,tx-device", 0);
 	if (!wcd937x->txnode) {
@@ -2897,6 +2904,12 @@ static int wcd937x_add_slave_components(struct wcd937x_priv *wcd937x,
 
 	component_match_add_release(dev, matchptr, component_release_of,
 				    component_compare_of, wcd937x->txnode);
+	if (IS_ERR(*matchptr)) {
+		ret = PTR_ERR(*matchptr);
+		of_node_put(wcd937x->txnode);
+		wcd937x->txnode = NULL;
+		return ret;
+	}
 
 	return 0;
 }
-- 
2.54.0 (Apple Git-157)

