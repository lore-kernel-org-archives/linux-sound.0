Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389135;
	b=x0nk3g2ORJiSJut01/e9HrYPTmatdMAPd8LkRzxhIrD0u4m48VtFXRY//SJEgEKk9uaq
	 2aZvwFzZYZ2nVQ3eXiW4yM8wC7DuojYwcBFPnNI1psqTLPxSYbRW79WTBy6OndpoP+3pS
	 mGuFNajHGWIPQaVACfA43o17MZSnuGtHdDWyUpHYY0HZSzKl4L4hG4m6uYrrYj/wgosHa
	 kWHGog4c+xBD7EITku5xyQpu+XaFVjSeU0gnXIcscwdsIMisBkP7kbxK7bmSusF6VnUDw
	 SAwvVQQWBtp1xRuzLLdtAANMrCTepkjJkPm70qci3IpY9GNWrNBlHt4p+YMHx3s2Aeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AhWzqPYsIL97TBCaPDjpl4MGqkCv254gagKYOxew5ug=;
	b=1KNlUkpCp+T+m3x1H07RKArroxKvoeTPUcIHDOdVGPFTf+Y1du/HrLc49bBAF5/m6aR7
	 MOYOt8XNG5wGBPwzdBbFb8TAAZYCiTfZsOMkZokbVeTc7k+NAEFqifUPlYDiJyGp0Y055
	 inR0m28IWo+iksN9DFJw3NaYIT03CPwHQC+19BVcjSBz+vO4VEpsuGiPdN5qMabt8Nc5T
	 0XARYxo827/JyFd/ORcRl9eQ+gQt2J3I5EMZl/O6jOV9RbkqhUhlmoA97U1u/GcjlCKLZ
	 ORvyF0xcz9ZfkkpVne6NESvgF2USwQpB7gSGTLZbUXEOCQNujMcBENxcwBx/FAJlZGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZQYYGsLz;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93196606A333
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 12:58:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93196606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZQYYGsLz
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f0458cc9easo9636255ad.3
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 04:58:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796389134; x=1796993934; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AhWzqPYsIL97TBCaPDjpl4MGqkCv254gagKYOxew5ug=;
        b=ZQYYGsLzj0/YGsWvvy32Q+uh+7r/zyOeSWEWyPvSvEAknYsOj+oQ6KGioSxWnZ8hqO
         xQ644Vmy83zkZ0aWZEFYYW/C2rEFBikedVjbsprFEVv+WovAzyvWY6BWp5wAgFBkh7rW
         +MJX0nxZFbX5nqxAoVRHPNXKUkCCIxj5o0eRE4eJBJ0k+1S+68H01kvBwg4oD8LFwofG
         +99RETKpiR+T5pGVT+y7J2oxKif5Te6jz0kn1NAO8/235Kg2STGoyicEleoaY2y7ApVv
         AhS5L0diJkg/17FAcpIhxqjk5vWu06A1od/Rt/KTOkmhZ/Bn8AYAKYZIt3nac8f29Clz
         JprA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796389134; x=1796993934;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AhWzqPYsIL97TBCaPDjpl4MGqkCv254gagKYOxew5ug=;
        b=wyUmXlWnBjbRjOCL6cGtinT6gJ8z2Zsulliw/2VYYSE28cmaPrfzDoqet/suKJY7LW
         gifkGpG9tOa9pylO6f8AtVmRPgrXunLTARdpRWsJ3AMcdwzPslhHbLL/EeVsW7XIq73D
         A4RCkmJaBaVL7MnMsvtwssv4EUOcyt0eD/DuzFewqeKA17XtxVKwcw2WdprAOlOHlj55
         IijLShZ3wsGCgVukgrhh6MUFB6PiU2pdtJBU/XQRhl8MqTt7jOBNJrpZAWTLCSwFbXuM
         iLERD/1LyLy3HIbq+b5VbzhdxihwjC9YUjrfMiv8HNhAWtPI9WcXcHMbfaO6+XiYuKwk
         Jnlw==
X-Forwarded-Encrypted: i=1; AL+hErGJAU1KUi/dxRlW7e1UOfuL3QA96OuVzA/XRWZ5pwlMW7cBkepNqyj+hEvymnd5bbMvla/+3NHuYEZUoA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEq2rTQ9WZWV72AoB3NhZevYtmEJJs4hM4zozhqowxfjDd09/+5
	0eIClslHvQsLe4wrRbLrr6/iKkmrCJhP1gfPsDfPltXJkhjP0vvpK5OY
X-Gm-Gg: AZFdTZffTyZwTqS6VRfvmzVLVpc7ZvES++Xqkt0qATQ53nGeae0jU3q4lskh/Wqua6c
	lS7bAgLafJIDRt3ssRTG3IIiPbX6qrFRFQrkV76TTZ1kpxxCQ0QcEPZw/UwqFlfZe0YRVoOCpjZ
	ORP3G6vVQwoKAQidBESk8NjICrBpgv1hdxeZpV3mQKdZ5YbNNtE6Cgv4xcKBORlmNZAb2cwaoWm
	ge11kAAR9hif++PBYPeKD4UKbUPzMr7BM6DR0T6R1cJM29nIrQV1Ao2QHbJTSKLYpB3b0FtWuVi
	XhdonfWaRkMnHtcq2wg8AAuu8RRilbc+If60OwYpKueZSTXc/5A1p1k0FUxVI1InXLWjiaI8p/e
	boIcHxdXWe2FFYSbyObGCoRXZCOSty4/Ryuhv+8sVza8020qmrRd5mfJ9G/20VlyoK5j4xFOt2N
	d29sXTvZhOejf1Ux3DA9WmpZwaTeYlVhkmIjcD7q6LqE33CdgR07bpLGzEBaNCz7QNLykDhhgjh
	6nsz10Sfed10JuTVwayBZeL1BbpgPujJwy7s+p8vJhBKbZ9Kgbbdb/9LvEowwG0ElDH7N8lfyz9
	ooFNCQNrILilYUMcKYNy7iR+K93Oyk4FtllYGGr+aCWEuG6lrg7ZNRjmSf8Vq1Upaa89jITIKT7
	WNg==
X-Received: by 2002:a17:90b:5866:b0:3b0:9deb:d994 with SMTP id 98e67ed59e1d1-3b5e06887b3mr1600811a91.64.1796389133784;
        Fri, 04 Dec 2026 04:58:53 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad4:154b::21f:db])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d9893asm9268717a91.16.2026.12.04.04.58.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 04:58:53 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Zhiqi Zhang <zhiqizhangg@gmail.com>
Subject: [PATCH v2 2/4] ASoC: codecs: wcd937x: check component match allocation
Date: Fri,  4 Dec 2026 20:58:35 +0800
Message-ID: <20261204125837.81419-3-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261204125837.81419-1-zhiqizhangg@gmail.com>
References: <20261204125837.81419-1-zhiqizhangg@gmail.com>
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

