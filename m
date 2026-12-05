Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452761;
	b=ntN7oiioQyTlWZtQ1q+HtX24hOXG9ptX4Z6ubm+vWEmtgZMC4OjbBiADDbcSyYLSwOGB
	 YrU7TgSTPJ3muVU+x9R1yttpUQ/t3ky/5UnFrzNPkDs/8tYepd2vt46fhfL3gdxddh2/n
	 A9sFT5RJhohAyGgpLz8MtLOR38aHbHB4VlRDC2FoE72TBzjOZBCZ5lXxEXg3ihnKsFvbP
	 L0xaYchtAQCo60Xo9pOxR5nF5R0VxlTKE+uJFKmJyUpn+nCoQ1M6mh5/kGJPB4CWKHPkV
	 yXYBOebZjMLEX1HDFM2mxBfG9xZ09QvU9wcEYvcBaBQ7AhhtstWyrV1vrZbzYDHKK3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452761;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=1uy2ljWc4Lr2aHNlMvBfvCJduEUf1TQmHvvwtiRfdrY=;
	b=1/N4lgILDw1yXMcvoGol+csXenkxYVgLxfb5loPEZ5aXLOivnEIOfOpTFHbugAUoa5UL
	 nxMwvHemrmkzag+A2HyXzlpKGx+wadB8TPRW4vofAit82WIBAju+vYVDyYauFW11Xljf1
	 jCxFUYgSW1KBE87HaNgDcTDdKaFDiiNtR2aE8EVIWHEjIpZVn5ERfgTZDWyix3fBY7NIw
	 qlEyIQXFWQUuFM3m+tSzkahBU67zmmvJn/3Hv6TzbaCtB0gA38gg2L4wPxLKBNv8f7hQA
	 R1J/7l6SBT19viD+6GipwoS22SVUO7abXkCS1GmSMsTm3h2FMmj7Pae/c5UJi6zUwlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UiidPuab;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9C9E606A68F
	for <linux-sound@vger.kernel.org>; Sat,  5 Dec 2026 06:39:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9C9E606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UiidPuab
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38190551625so2015094eec.1
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 22:39:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452760; x=1797057560; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1uy2ljWc4Lr2aHNlMvBfvCJduEUf1TQmHvvwtiRfdrY=;
        b=UiidPuabGFYBwCEsDVP+tVP4J25uLgDEhIgnKmfgTFtWR0Xkp8MvAQ+I5xX31Z8dWk
         54rCsNJq5xXsdmhPMXsvGHlI09dAUxzrl2nAH/Bhv+lzhFtRCVNN7s62y/qJvp34eMw7
         lrAQiXxnuJen9Lvxvpq5o1TYTAUrp5BWb/qLrXhjuVcnbNqyOWY2YsRbk5pQMkL0sbky
         eJSBGgUS28nRCQYo+bitr+ntXwVFmd2Kbv7oxgqnPbHPpmLH2LdOf3DeToRfeg5ZgST6
         VgY8LxeX3ztV+OAGc2YlbDOxWWhJtsjgqoCHrD+SkVoHaQr8Dhs7A4AdDqIgI9mcQ64x
         EK/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452760; x=1797057560;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1uy2ljWc4Lr2aHNlMvBfvCJduEUf1TQmHvvwtiRfdrY=;
        b=APqHKSKZKKaqRDeceCmF09CpVF/rYIrCYrv+ZHT8/R36N0L/GhmMoe4sQufqwV0Lgl
         AlU+w9GhoQbzfgI4xnna75548keUqwJ61hS8jLyoltD5e3y9T5tQ8D8eu5WW2TDWVnF0
         UVlIl++9ioiqcdPOI/Gr11/zrOMhA1gpsTPykz+oq0xKE+oYIuL2IRVc6LXot3M7bXRh
         UlI7ExD3ZUjJiJO0uvXMUvc0TaW0L74s3mfXRLQcrOow8geBSiceD3JlWxbTxnRAbrKm
         4CfgElfSvM+KVPvlB6fU8eP7ZIut1Dws3Lxbk6/AQ7+yTlxAp3ukCpfvitfuShTmXziL
         kdcA==
X-Forwarded-Encrypted: i=1; AL+hErGNo4zqwJumF8EhkCCRNoIq3mu8HpikIlS3K1SvU0blyxXEz7hORKMKueMPzsz9hpCY6XIrueS3ct89iA==@vger.kernel.org
X-Gm-Message-State: AB4q+uG35zF54MtPgUUwfVl8BVyrBmN3FZQYXkdiOTHu1cqBjLfK+Ije
	GSLz/XPhgIeYCw5fDULaMaDvwYf9omftlw6lio6QBlwCV8pkZotiIWYo
X-Gm-Gg: AZFdTZfueJRKjB6f88cz9US7EnIQUDw5gm3RFg5Y9YLLRnZKAkMviHkBYhY6ozyCisX
	lD4Ndw//GVYifkHb9l1MseRaTboUVtEwSlsVa+qYSnRTVhYJhEqebagk1Ja/U193q/kyl0//Kmh
	qv/P4d1fHS7Asx0ZZckD3xjvAGRMRlrrzM+W5Vnlj8DtdsG9wiyF1LYtBx5KHpQayiJUnQI5KJG
	923CLPnPKkefRoKpAxDm+I6eexB2mCvzBsM2bmiiknNaEOF1wLz8ziYVqrRYpGptW0lrpQ0PyN5
	acKKuv+g+19uMcDJCd7IKRbNRZcT0boSLx2YexXDILPHHpw/hJOj9Cy67I3qA231VdVkZogn9DY
	x5FMnmcFSS0/LLaB3IWoHzwpGt8ubzcumB7PtLM022PjBGq1LaIteYfo4MMG9ac1keW6nX8zdZa
	s1sa+pHiuuMgsJQznRhnvcssyClmFBSNCJP+fL/xOSSFwNeLF6IlMDaDCN4cn+eDVIVEcDyVb7j
	Lx5DFlr4TO6ex8tlmlybYUI596/zrK71JcOQEjyjq+8bhNh23FPqAozVTSzZVC7CHjiHaka5ULw
	sqNuGtZBT/Nv/01oSK1R/qr/NSJHAgEQVEWNnLGFSzUdzmE5hkb+Qo8nEY+IOPX2Qg6BBhutFRC
	2x1bn9o3svHBsZpZYFQ==
X-Received: by 2002:a05:7300:1899:b0:372:14fb:2573 with SMTP id 5a478bee46e88-387521946bfmr5657367eec.20.1796452759993;
        Fri, 04 Dec 2026 22:39:19 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:17a1:4895:5021:5d36])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875221a4a3sm14754370eec.24.2026.12.04.22.39.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:39:19 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Fri, 04 Dec 2026 22:38:30 -0800
Subject: [PATCH 02/12] pinctrl: devicetree: Do not re-claim hogs for
 sibling devices
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-pinctrl-fwnode-fix-v1-2-8589cbd35fb2@gmail.com>
References: <20261204-pinctrl-fwnode-fix-v1-0-8589cbd35fb2@gmail.com>
In-Reply-To: <20261204-pinctrl-fwnode-fix-v1-0-8589cbd35fb2@gmail.com>
To: Support Opensource <support.opensource@diasemi.com>, 
 Linus Walleij <linusw@kernel.org>, 
 Charles Keepax <ckeepax@opensource.cirrus.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Laxman Dewangan <ldewangan@nvidia.com>, 
 Richard Fitzgerald <rf@opensource.cirrus.com>, Lee Jones <lee@kernel.org>, 
 Joseph Chen <chenjh@rock-chips.com>, Heiko Stuebner <heiko@sntech.de>, 
 Herve Codina <herve.codina@bootlin.com>, 
 Christophe Leroy <chleroy@kernel.org>, 
 David Rhodes <david.rhodes@cirrus.com>, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, 
 Nikita Shubin <nikita.shubin@maquefel.me>
Cc: Bartosz Golaszewski <brgl@kernel.org>, 
 Haotian Zhang <vulab@iscas.ac.cn>, linux-gpio@vger.kernel.org, 
 linux-sound@vger.kernel.org, patches@opensource.cirrus.com, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev

Self-referenced pin configurations on a pin controller's DT node are
hogs claimed by pinctrl_claim_hogs() when the controller is enabled.
During non-hog lookups for a sibling device sharing that DT node (such
as a gpio_device registered on the same node), dt_find_controller()
previously called get_pinctrl_dev_from_of_node() before checking whether
np_pctldev matches the device's own node, causing it to find the already
registered controller and fail with -EINVAL when trying to re-claim the
hogs.

Lift hog policy out of dt_find_controller() by having it stop and
return NULL at the caller's own node before consulting
get_pinctrl_dev_from_of_node(). In dt_to_map_one_config(), consumer
lookups skip self-referenced configs, while hog claiming maps only
configs belonging to hog_pctldev instead of registering dead external
maps into pinctrl_maps.

Fixes: b2083062a3b4 ("pinctrl: do not defer device tree hogs")
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/pinctrl/devicetree.c | 33 ++++++++++++++++++---------------
 1 file changed, 18 insertions(+), 15 deletions(-)

diff --git a/drivers/pinctrl/devicetree.c b/drivers/pinctrl/devicetree.c
index 69e701cb9c1f..f61a8c75e9e2 100644
--- a/drivers/pinctrl/devicetree.c
+++ b/drivers/pinctrl/devicetree.c
@@ -111,9 +111,8 @@ struct pinctrl_dev *of_pinctrl_get(struct device_node *np)
 }
 EXPORT_SYMBOL_GPL(of_pinctrl_get);
 
-static struct pinctrl_dev *dt_find_controller(struct pinctrl *p,
-					      struct pinctrl_dev *hog_pctldev,
-					      struct device_node *np_config)
+static struct pinctrl_dev *dt_find_controller(struct device_node *np_config,
+					      const struct device_node *stop_node)
 {
 	struct device_node *np_pctldev __free(device_node) = of_node_get(np_config);
 	struct pinctrl_dev *pctldev;
@@ -130,19 +129,11 @@ static struct pinctrl_dev *dt_find_controller(struct pinctrl *p,
 				return ERR_PTR(-EPROBE_DEFER);
 			return ERR_PTR(-ENODEV);
 		}
-		/* If we're creating a hog we can use the passed pctldev */
-		if (hog_pctldev && np_pctldev == p->dev->of_node)
-			return hog_pctldev;
+		if (np_pctldev == stop_node)
+			return NULL;
 		pctldev = get_pinctrl_dev_from_of_node(np_pctldev);
 		if (pctldev)
 			return pctldev;
-		/*
-		 * Do not defer probing of hogs (circular loop).
-		 *
-		 * Return NULL to let the caller skip self-referenced configs.
-		 */
-		if (np_pctldev == p->dev->of_node)
-			return NULL;
 	}
 }
 
@@ -157,11 +148,23 @@ static int dt_to_map_one_config(struct pinctrl *p,
 	struct pinctrl_map *map;
 	unsigned int num_maps;
 
-	pctldev = dt_find_controller(p, hog_pctldev, np_config);
+	pctldev = dt_find_controller(np_config, p->dev->of_node);
 	if (IS_ERR(pctldev))
 		return PTR_ERR(pctldev);
-	if (!pctldev)
+	if (!pctldev) {
+		/*
+		 * Self-referenced configs are hogs (or belong to an unregistered
+		 * child controller). Use hog_pctldev during hog claiming
+		 * (not on pinctrldev_list yet), or skip on normal lookups to
+		 * avoid circular deferral and sibling re-claiming of hogs.
+		 */
+		if (!hog_pctldev)
+			return 0;
+		pctldev = hog_pctldev;
+	} else if (hog_pctldev) {
+		/* Skip external controller configs while claiming hogs */
 		return 0;
+	}
 
 	/*
 	 * Call pinctrl driver to parse device tree node, and

-- 
2.56.1.987.g2ec0ab4260-goog

