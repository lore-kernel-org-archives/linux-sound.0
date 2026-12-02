Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219782;
	b=YtTWdt4H3XnJip8/ahGyR9aZZzNFRsspr5eEln7yDD5d5tL+o8ExlN4biVWhrn63WNg0
	 0cWMqfADlw6xJEdiHnJTNzmRIjupYhTZ/5vTrkQZGUZ/hlBo4utpweXiDLdd838MF4h//
	 50Tts6JjJUkd+mHOe2uiA14Qflp+YLHu5JqcjK47DTk0+2krzulgA7j206E/B9Ik1FjZf
	 KvrmWY+AunejZQYTiJeKmVbH6vQ0/Jj7A0qEa/VZPlj4S7WAQuhnkPTQdcQG/nudATLxh
	 Uz/87plbcrs/jt9jEK7Bz9BxAFlKp9mIHAJNywDW4l1ZkjU9/po7cgL5YlaAcmVPYrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=boXhKvKkVD3+TEs9OcTglkM8lZQ4ieNvOAEVNgt64y4=;
	b=0vEiWoxdmno5jO92pC7cDi+8baqgBq/9/rq12Ir+8Ve/EgJQIg0sSufG41zb4FnKnjcB
	 EJcP/vH7Ip2fIf67WvdHvIxgvKdaxHrn0Lc95vSzfnmLTZEBrnJizub8O2TDGH1sDne1r
	 w9vQe4hGJ7fD8V+fSrN4sn6+pStXnTHK5UywTeHlE05A0INFVXegKQ11ZiXlsI1yaKd/T
	 OndHylN0aauRP7VYcOhEDGYICZjKc0Tb5t1QHjLmxnA8gfaucdMeyiABnQ5TKcOFifgB1
	 l1DoyRxtiPs7Y9YMX+o4FnyjfC0PrvPdRxjTm17kEaudL9stVIS70bSRadgmp4mXWcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K1m2GjkI;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49EE8606A327
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 13:56:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49EE8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K1m2GjkI
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8c5ebbc5150so8892057b3a.3
        for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 05:56:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796219781; x=1796824581; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=boXhKvKkVD3+TEs9OcTglkM8lZQ4ieNvOAEVNgt64y4=;
        b=K1m2GjkIzdZCMoR0NZQS0wocAJZEMq4VJLpTG+uavpf6jCH+0BjFoq3j0InUYxoYv+
         XUj9veNvzjJy10wSExq0Hh35Xfw3SUTIlIWJ9e4Z8+6hc2IRYAvvjwAzjEwLXbVVMSQi
         jtIARDkFx+YbSSNHzNeDD6Aw9g2JK9iWXZz8cYCDGtusnKxpRW8qjbmbE/RJp6xGgEMJ
         IHn6JEVVxacCI+CbHRm95Qz4OtFP6gKo2y+OHqi3t+wsrtFTw1Ey3Y8mOyZC7kLIg1T/
         1BgDiYJHk0sLGkeIZAYbvZcX987NTzjT1zrogNSdI8F/UwY0VuBGVNeMdvpzmU+7sqfW
         OMmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796219781; x=1796824581;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=boXhKvKkVD3+TEs9OcTglkM8lZQ4ieNvOAEVNgt64y4=;
        b=U2GOlfavd8ZJSA7MoQ06qOzHCwkuIhoJYQO0cPRSqdIcFGQm5h5qqgymFSnvxHlpbr
         sfJMyJTTtHYVzPAzXZIxWItyN2Hege6Wye6T+p/X5tDxIp64zfkdVwa7195ii5/KHuKj
         /s+t+DLaP+AIzQlJjsUMbKjUhoA2g3tWGr23R3a7qtpfXxoT4Z+L4Ml0w+sWEE4UR5NO
         3+hkAguzILmuoDWht40sCm49Uf7w70GCqZC7zRF8KcTmRX1et2XhPUfbrc3nMj/cfBlm
         uECJRGja6Ig0RBEVwIPxlZx80YxDGjShrNwblzGqlHtT9SjfZ6CnyFxKP4oJaAz2L+RH
         Wh2g==
X-Gm-Message-State: APuU4Z8bCtIuQQRUgpkWCkqV4lLjJkigT8ddIwhZoYSsCfZU5PAPOGY3
	u/z/ZmVaIbQI3HAkhz47rzihhmVAztR6HChlRF8MKcqpeEQJz+VkPpwR
X-Gm-Gg: AZFdTZcsNUXH/hF2mEiKiLcVtTtycWA1VyiUWGuqKeEKXrAhLDh7yH1noHiHvHpcYr2
	Bu9ZJzQHRRLPRBTCYjkajLlfwoTEcJDOokpG/tu3aTBF47aQZhIZUxe9NnRplzKUlCSp/SsVWKm
	AH+AwrJuQv7AUhqtWGDl7/R8gMALvZSZGDVcU+F7TM55YOnVkI9s1OOPUd/JIg/2anf0N6XzQV4
	t1vqdhoEmY8ZgrrEU2/9gn+Hgi+Mvwu7DI1T/YJSbimdzlu/37SX5Gtms1hxau4OWMIZ68+SDax
	WL34qetdrarfnTUP29g/YEkF4hBJW6Zlu6bT7OVTkHf27vKbFX5Dzi7690GgJYRJ8E5H6Lcvsnt
	4NzSkFDADepAAaoHSC6wt5NNpic+0h1Q9cbxSxSzCBv9WwWgyrkmtopIQJdsEpR2fXo67wpzAz5
	2dQk32pSL8zCKrYgM2ozKOTBa1VOP53xCTis7D8mp0U/LljUJvdKWRYfNxTZ3NcnntklttqNl/q
	pHli9LxLXaKSRC3ra885odYZuLA/srsS5XZ6zqXIym8hhkMIck2hbfNu0mN58ynnEh1uZiMKEoq
	bRjz9i3HaoYtADlLP7lUs1ko7aOIXREN/1g+wlFF3+3lJR3X0CQ1
X-Received: by 2002:a05:6a00:124c:b0:8b1:e8dc:c894 with SMTP id d2e1a72fcca58-8c8792b61d8mr41493298b3a.5.1796219781501;
        Wed, 02 Dec 2026 05:56:21 -0800 (PST)
Received: from localhost.localdomain ([103.177.252.234])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873442863sm22259516b3a.43.2026.12.02.05.56.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:56:21 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: perex@perex.cz,
	tiwai@suse.de,
	thierry.reding@kernel.org,
	jonathanh@nvidia.com
Cc: linux-sound@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>
Subject: [PATCH] ALSA: hda: tegra: Fix shortname truncation warning
Date: Wed,  2 Dec 2026 13:55:12 +0000
Message-ID: <20261202135512.3768-1-sreekuttan2156239@gmail.com>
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
 sound/hda/controllers/tegra.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/hda/controllers/tegra.c b/sound/hda/controllers/tegra.c
index ae9c0d3d1afe..fb98b07725fd 100644
--- a/sound/hda/controllers/tegra.c
+++ b/sound/hda/controllers/tegra.c
@@ -390,7 +390,7 @@ static int hda_tegra_first_init(struct azx *chip, struct platform_device *pdev)
 	sname = of_get_property(np, "nvidia,model", NULL);
 	if (!sname)
 		sname = drv_name;
-	if (strlen(sname) > sizeof(card->shortname))
+	if (strlen(sname) >= sizeof(card->shortname))
 		dev_info(card->dev, "truncating shortname for card\n");
 	strscpy(card->shortname, sname);
 
-- 
2.55.0

