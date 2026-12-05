Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452766;
	b=5LKycdIbp+0EU+TDE7A31RyEcHoyL9moFgyYCsr/fpLMqAgU+k8FpXZZrYHqVrZXnXwR
	 ipkIpDLpyn/K1pmz/CoxmDZjozj+LDzrkkLfMtDCHqVrAWwbQYvHq5aheWpTMODciVTUp
	 PfiOklTRJBxWOWi1h9Yd6LXDKnxULnndKqfQbymh3gCQ+JoOdDOM/pAhak4Ch81QfhUHC
	 0bZsAWTgS0oV7kJMH67YsuQfLRzjkRhKN61Gnz9uVXHFM91QkLigE/5beJ7VJgLVbkPO6
	 N++KWRQmqSeYpWy4hUJlMWzKPRsyuPwk1l4t4na5EvlXVuEbEQgmoiOK5snBogBp9Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=FgwEI34YtVKm6XF+tnDCdIW3aOv8spS8kUfjMDgKKX0=;
	b=PArUYjjpmuAbWsXWV1AYiAmQarqlzKcKfcPK7xTGjkgKZHGtEh5sW1THz92hRosqDXWx
	 3PyjKp5VeQTYMMjVAgXvsQwGgttwnnVBjhQaotD8ZGFX2075+SYQMR/+GQ/yAlEleiYrS
	 r+gpf5L5baROEJWmx7QYLbevnepRWlMh1DhGB2cYq8kX6MnTa42Db4qfRMkVTjWku5xQz
	 ycNBXhRytUSaVm0EkDzABLlCljze3y21dXpEXgEw3YOO1ZN603UYpzLGBIZTdeg0cCFzo
	 t4+XG13QoNpk/0X/3iAj06h1zfzoIo4WdUSSf0B51By/5cIRBA7X0POPjX24ey5uq7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i1CXaQJL;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5A7360A2603
	for <linux-sound@vger.kernel.org>; Sat,  5 Dec 2026 06:39:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5A7360A2603
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i1CXaQJL
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3866a784546so2341825eec.0
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 22:39:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452765; x=1797057565; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FgwEI34YtVKm6XF+tnDCdIW3aOv8spS8kUfjMDgKKX0=;
        b=i1CXaQJLfYcvaOLD4R7YpQiAC543Ctwj6PuAGHMBXW2yYGFgo/QJcGl6UDgevjcpYW
         VhtZ2tpO+fvE4XHhlLbFEru2BhYUqtTZEvzVx6YrwY9pF5Ar4cQGPscoLSY8o5iLMwUq
         nrGNhNXy4xam658O/jRaFKL8P2JOLhB4XeQN95h35kSYltcFmwxJ8GSNODLqlkxY6d7r
         VfrZfnwwmQzypqn9cSLxAZ9JXZgOAft5Wqw3M2rkzgh9MmE9QwlOqFZvj9Z4Ac4lNIIC
         fZzm3uGi37jReMi+mLAMAd/DUO4U7h5jbyJij/zlxpvpqFz6aUGtJxMxGcU3Wr0xNOqe
         u4Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452765; x=1797057565;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FgwEI34YtVKm6XF+tnDCdIW3aOv8spS8kUfjMDgKKX0=;
        b=TKRcKkuULeI4Epp3xmV1sdu0ZZY0OxyD0qFjujqxVxskHFpE0rKfedfapG1WKawhX0
         zlDjKMYnSeP5VhhRSQaFqNGAKFvFDZ5pA1botkdwDWs32MGDOH/9lrNpOy502BdevHmk
         jzsLZSLIIbGAtXnjvNp+7lLzvBvz9Qa7TxpcPN/bbmYDykE2VuRx61ELLeERr0bZ0IB3
         /BXSNj6glbfTmQTgNATxZNt/Tiy/E1m8kZWo2tPqSFvixfwFDJ/mcO21Ip9vyYX4xlNj
         EtKASjARpfEfv9jIQYPU0JmSVDxXCFt2ZUNqqzLQnMgC9ZxC/M/Qzh3XreSjwaCgXpv5
         w9pg==
X-Forwarded-Encrypted: i=1; AL+hErErbzWJsLwg3UmZNSnfvrQ1Lros98G/17NJX20KUtRGjteP3lKBJ9BisiXYEH52hTevHIgYBXg37udIbQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEREayfc/B9XCWzt3ZvkEgfjPTQ/jpOFPgQcVtEx37fpWrZGxtV
	J36MbR0f5uKgm9UNh/t9Ka/1JPHQEOPpojzqDMZGPHgCUlU1y0GrOLh+
X-Gm-Gg: AZFdTZd8kGWC0klS/2SUwxkevWr3w2GudQMWbgL/uhCNMcXO/n4++r9zZqz+hoxmI+u
	69G5IbpxcWWYHMHeaZMomL0asKOaOwJMV2BB1iWP2aq8B/dYIn8QG7OaiNRbSevivuaEa8uGRwF
	fo7RSD7/K2CHkgTWcWaXW6vtucWQ8uHrcWiUykneN/MriOUA9TqcR+sw5GLkdM5no80bXOMCiLW
	ikbGl0XrAFIafHup8Br8DwADulHda1wKLRy2siI27FjI59T1ot76EhgwtDSwNNwkxrk+RsHkQga
	AC3a5k37Rgr0wFUZL19abiM8UmAxv1gcTEi3C9h+Hd+l/objceT32DfmGkZD/BGbAkv5NsKWDqO
	EH4L5DztYajJUbQvwoI0EX3GVqiX0N/qi8YQzl1XwRYOZAfjRZ6/C6dFVp8NB4g3KBuN2S1l/UW
	jJzEIgyKDkgQaHSRWwEPVOMlQFYvA0Cj4v0kZUKH3xZpMe3fFzH4Q58kLGxGNKkBhwmQNWexlmq
	+i7xmz5e9ieCR1oBV9l+YjXzs5i5QHgrrv4H/oZAKl2K04gNsq6KRB3ePyVV3IEZQNb7+07HdOm
	ltpa+EWs7vHQrdjmh8PyH31uohhA1a+QErqdOTUsRXDLdBcMjnZd1pWHArfbh5mP8uA7tXW9ogf
	EXVoV47xyhzhG9YA2bg==
X-Received: by 2002:a05:7300:df04:b0:386:b070:6f1c with SMTP id 5a478bee46e88-387521080eemr6203593eec.21.1796452764884;
        Fri, 04 Dec 2026 22:39:24 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:17a1:4895:5021:5d36])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875221a4a3sm14754370eec.24.2026.12.04.22.39.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:39:24 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Fri, 04 Dec 2026 22:38:33 -0800
Subject: [PATCH 05/12] pinctrl: as3722: Fix firmware node reference count
 underflow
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
Message-Id: <20261204-pinctrl-fwnode-fix-v1-5-8589cbd35fb2@gmail.com>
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

as3722_pinctrl_probe() attaches the parent MFD device's firmware node
to the child platform device using device_set_node() without taking a
reference. On teardown, platform_device_release() calls
device_remove_software_node() and fwnode_handle_put(), underflowing the
parent's reference count and prematurely tearing down a parent software
node.

Drop device_set_node() and pass the parent device's firmware node
directly via pinctrl_desc.fwnode and gpio_chip.fwnode instead of
mutating the registered platform device during probe.

Fixes: c8ce87820607 ("pincntrl: add support for ams AS3722 pin control driver")
Fixes: ce852837335a ("pinctrl: Propagate firmware node from a parent device")
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/pinctrl/pinctrl-as3722.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-as3722.c b/drivers/pinctrl/pinctrl-as3722.c
index 08d1b55b014b..470d55b86072 100644
--- a/drivers/pinctrl/pinctrl-as3722.c
+++ b/drivers/pinctrl/pinctrl-as3722.c
@@ -542,8 +542,6 @@ static int as3722_pinctrl_probe(struct platform_device *pdev)
 	struct as3722_pctrl_info *as_pci;
 	int ret;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	as_pci = devm_kzalloc_obj(&pdev->dev, *as_pci);
 	if (!as_pci)
 		return -ENOMEM;
@@ -558,6 +556,7 @@ static int as3722_pinctrl_probe(struct platform_device *pdev)
 	as_pci->pin_groups = as3722_pingroups;
 	as_pci->num_pin_groups = ARRAY_SIZE(as3722_pingroups);
 	as3722_pinctrl_desc.name = dev_name(&pdev->dev);
+	as3722_pinctrl_desc.fwnode = dev_fwnode(pdev->dev.parent);
 	as_pci->pctl = devm_pinctrl_register(&pdev->dev, &as3722_pinctrl_desc,
 					     as_pci);
 	if (IS_ERR(as_pci->pctl)) {
@@ -567,6 +566,7 @@ static int as3722_pinctrl_probe(struct platform_device *pdev)
 
 	as_pci->gpio_chip = as3722_gpio_chip;
 	as_pci->gpio_chip.parent = &pdev->dev;
+	as_pci->gpio_chip.fwnode = dev_fwnode(pdev->dev.parent);
 	ret = devm_gpiochip_add_data(&pdev->dev, &as_pci->gpio_chip, as_pci);
 	if (ret < 0) {
 		dev_err(&pdev->dev, "Couldn't register gpiochip, %d\n", ret);

-- 
2.56.1.987.g2ec0ab4260-goog

