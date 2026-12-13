Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797142528;
	b=MzpJVkYyW1m2VPr15AV0Xwl1mpoEnKriqC0Ay9NnxBs4PirhVQPHccEiraUNO8ZitzzR
	 ot0arAqWlY1cA8u+Yr1VvohiF/0ltzTsuXnoVlg+KLqcLinGlnCsmoU3vQmO4UFHZ/XXC
	 jinyXMb47d5OzGfIpjLgyaHa5pwfXtOSW35vcke4SlezvHrQzEBTXQ9HkXqL+qSRje73O
	 hVKVOjEodItYfE0fI0WPqJyWvNDXERoQm3lolnY5JzUr20k44wQcOTytIk2tlGhYW3sXl
	 44qW0+jtHm1LCqvQHXHFiuj8xEPMPtLsSsmspcVIzDXuz2j5GM4YspO2RX+dHxVdN8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797142528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ePFLwvk7/smjtXqWmnL7Gf1teWTYixTlReuBt0tDOAE=;
	b=hczXzRVu8dbdL2c4Or05ZMeH1MxMGRtsIOn50QtIkbzGaW8Ef2VvU/pn/6xm9Evc3nh/
	 Q0402oA5nSAWwyLb6Vw5AMP4GotQcYOW604+EpAaSpNbyE4ZTEG5OM8PTvdjtOrZk7XX1
	 P7HxrhZ9iEDd9UzK6MpYrepIKjx/5jHpG39/fq1ErSUCYpI5+lDOSKK2Ne1lqKQBwfsC6
	 cmfwh0o9R2UgdXM98Rdx+IIDW98RlHzINCdrcEU76iZuqw85rey5THTYi7B/dRTBP1lDv
	 osY7OxEbZnos5++2UiN3fSKkIQCTg7jwRjzeWGO6eSFoDYU+79TXYCTiWFlxQFW3J/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Y5jz/fLN";
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09738606A6A5
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 06:15:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09738606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y5jz/fLN
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3282db206d3so5294466eec.0
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 22:15:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797142527; x=1797747327; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ePFLwvk7/smjtXqWmnL7Gf1teWTYixTlReuBt0tDOAE=;
        b=Y5jz/fLNGqioTieSeZERmQCSECFdIQn8T3kJr4CoWb0qoWVlIfTplk7g3j7cGqZeTX
         yeWbIHFfWYEMYSnN2gTpr5yN6555FNpjhderI7xdsreLdIEi6/Vu2e3mB4KNPbBk5ro4
         OCxabsrNGPMbqfC/95abR1Yf51SV73VtcUw6CJ74xaP2YdGPuhn0KQzZubEMZsW9Y8ys
         ajtk3pJLBrEOFeIKejXM+AYHeTOnMbQXPKDsk6KmIvTPBjkgzqkxvnrWRgYA7wMouFqC
         aN0328STWUf6Jl9b9EA4T1n41jYI/HMZatXkxEu/sA82lEbPKkthTtDm/PVBvd6wzi7N
         6jaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797142527; x=1797747327;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ePFLwvk7/smjtXqWmnL7Gf1teWTYixTlReuBt0tDOAE=;
        b=cfxlqpEdt1dTtQ8uLZxy5PDShne9QfV9bRWD6xyGMIyE4Hun3KPkFKj37UlNs8ssjL
         EFqoagudhSXLYOw5mriWY2F/MEkZgZR9CjALi0j+1kuySqQcRZEQHlZrdRLf1teFrvZW
         OOIn5gTzEzYuhF6gdCZU1SXQ9GeDX0cGjcHpme+a9Q7wF+pjDpkLRkGbh/elZS7Yf4bt
         zFcbbFsD2FqvDohaPl63V9if7j7wjNZPx+CFSq6JTsB3PSFQePAmFdI3VSJ8ibgqyYML
         boSVjLO/se4XKlNVOTD/7N9B2iGQi7DIb/CJtDi0JJW3bHU3C5ZTD2VF/17xkVWqMUDV
         jfxg==
X-Forwarded-Encrypted: i=1; AL+hErH2+N/qmmzGAevnymKISyrPqa+tphDutppNmIGWNnEPY1uvXafJFf7jPiqq8FDaSUGnJvSC9Pb2CGlhNA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFUaSplvPTjHyBk2rnU631RburRYA6yy+dToSvIxdnPdWjPfGaQ
	jQu/gM+zK3lpUW0Kt6sJdxYntceL7wSSAlYDk86C7uxBMTnVkF755IDL
X-Gm-Gg: AZFdTZd/klSVfEwg2gDlb7oVsJt1/JDvQCj5kykKk777ZTWZE+NadExXJItPQRwgDKd
	IQJLsHBrF3r0GBjXFAw9ZfEyQd4DLyPtldb5P9QcNwfWdFEiXYYspPUBfGv04/xd3F1zacY+hUP
	sDHOAHA7RW41OfLT+Sm6lEDhsYjfg02IOR4kRvNJ6aMxo1cU7VETPyL2TTEJMpnCBTfpq6PNeC8
	K1st13C+cJYeCXG7K84QzkxzeuVFKdiqCgv82u/RR+TzJXUpFXBesYyCi+/L1ovBnl1c7FD8AmG
	ngceJkoCExf3C1j+//1DwfRlbBxnR9UniGkFblojKzAthQ5BcS1Qekbx5me9maFDo7w07NMeM/4
	vOQclzjiRXVDAUMYDjedr4Z6AA3pQh44waXSglQzozAs86H2AMOydmQYSn0DEQ3OK5nFlt3qFTx
	IdJGfW3FG6d9TRaJGoVf53sESLmZDg+3hWioFjKMhvJ2P3YtJUyuQqnfYOL8fF+mYOXLs1LdksO
	nAmvWboK+UUeKLxjYBvKwZc8sJAuwm6xUYH1nPmeMTS9pgb2v9plm+7bfb2RIkv/OLgtU37KKay
	x42uyV+jSwZ6a66LLEer4FEch5Sze1xYBigAU6si3pi3L3hCKGvPWowNeHhepIj+dSiLcsyTbYs
	R/S9xLH1HlhOzuFx9MpE=
X-Received: by 2002:a05:7300:1349:b0:387:4cfd:2e29 with SMTP id 5a478bee46e88-389fc97db3fmr3055812eec.34.1797142527106;
        Sat, 12 Dec 2026 22:15:27 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:97f2:a752:4e34:f621])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76ad6d9sm22145242eec.15.2026.12.12.22.15.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:15:26 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Sat, 12 Dec 2026 22:14:58 -0800
Subject: [PATCH v2 9/9] pinctrl: ep93xx: Pass parent fwnode via
 pinctrl_desc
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
Message-Id: <20261212-pinctrl-fwnode-fix-v2-9-f5c24be62f67@gmail.com>
References: <20261212-pinctrl-fwnode-fix-v2-0-f5c24be62f67@gmail.com>
In-Reply-To: <20261212-pinctrl-fwnode-fix-v2-0-f5c24be62f67@gmail.com>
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

ep93xx_pmx_probe() calls device_set_node() to copy the parent device's
firmware node onto the auxiliary device so
get_pinctrl_dev_from_fwnode() can match it.

Drop device_set_node() and supply the parent device's firmware node
directly via pinctrl_desc.fwnode instead of mutating the registered
auxiliary device during probe.

Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/pinctrl/pinctrl-ep93xx.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-ep93xx.c b/drivers/pinctrl/pinctrl-ep93xx.c
index abafbbb8fd6a..187c1e500b23 100644
--- a/drivers/pinctrl/pinctrl-ep93xx.c
+++ b/drivers/pinctrl/pinctrl-ep93xx.c
@@ -1401,8 +1401,8 @@ static int ep93xx_pmx_probe(struct auxiliary_device *adev,
 		return dev_err_probe(dev, -EINVAL, "unknown pin control model: %u\n", pmx->model);
 	}
 
-	/* using parent of_node to match in get_pinctrl_dev_from_of_node() */
-	device_set_node(dev, dev_fwnode(adev->dev.parent));
+	/* Use parent fwnode to match in get_pinctrl_dev_from_fwnode() */
+	ep93xx_pmx_desc.fwnode = dev_fwnode(dev->parent);
 	pmx->pctl = devm_pinctrl_register(dev, &ep93xx_pmx_desc, pmx);
 	if (IS_ERR(pmx->pctl))
 		return dev_err_probe(dev, PTR_ERR(pmx->pctl), "could not register pinmux driver\n");

-- 
2.56.1.987.g2ec0ab4260-goog

