Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452757;
	b=CIqVtYCdDPQ4CD51c3Kk1GiMhkOWJWsYh4T4MGWZ3zeBSmHj+2GX+K2irLBZs37bqq+F
	 9liv0UOZH3bziLhbek32AaPySNOqcTjIzAv3ZJOg3tvMZCQ/iwPMN1d7lZef6ediAROCn
	 8Ucr3nZoHleuOjKZx/S4ycDCl82g/tqxcTl3OmVcBvHGoRl95DmVFhZyBgA8gnDidqe2S
	 ABV8Yz43gTSKpmx9BHQu0wIdy+nqek3CxByaS+ECEucKdQ9YCFp9J3KwKL3vepqPETsgV
	 WkHMkTxh2XK40p72iB1SCnjaZz/w8nUo90bYKk/0IFfkr+02AMfeg8SMJYejmpXQWEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452757;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=/KdW2L5lZnbrQjnIC1INODxAZeTOOuPgV+ZqW6OEnKo=;
	b=RgeSgxHJfy7MFtF9sY6uRXP5VmCVYJWQ39qCDSfkM7wMapfftYmrg3OhPiuhJqoDHleT
	 CTmmrb74W3SqHnHBy93zihwsJo3Xg7bEsQhSCMFJXqLiQ9p7U+byBiKqYDjb+29HC5Ux6
	 nzhFxZiUL39uwlBtqQKR8ws9XfKEQgl3Ruy5oX1bJcJnfAQxC8toCnrguBvkXi4LP6stR
	 Dpcsh5n1ksCvI9tlDIYVwboYzib7anJgQ+03Hn1LAww5FSnOU/OblW29++smqbnkY09Rr
	 39vV7TsYSBqBMOeRg2FU/wLORPdjBjn8wpRRSWT+xInynxo8rmMPk79CVHF1gfiPP9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nDhxWYGt;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F7A0606A330
	for <linux-sound@vger.kernel.org>; Sat,  5 Dec 2026 06:39:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F7A0606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nDhxWYGt
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-33fb4680717so11191eec.1
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 22:39:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452757; x=1797057557; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/KdW2L5lZnbrQjnIC1INODxAZeTOOuPgV+ZqW6OEnKo=;
        b=nDhxWYGtdinL+6K2zyz5+8wo9z5qe2jKErEuGHxrvgS5ho8RVUFehSa8MYqdzmT8J6
         zMiTVKFyZgUoq0PzMn/ikJCnY1teO3Bjfz6SJY7ZIap7Nv5yuGvVruXTlW52Tj9iq6lB
         GUN84pEc+WutPhjHoZCtoB/SjEv8GQA9pJ7zC1ZuDLmtwRF7hqJ/O13FnTFU+HjhEhKS
         mwyTNsIXtGcFu9DqgW/x2Ql0nwXOE+qAWEoiqzdfrRA4fdvF9e/Ww8OuRscZPXML6gIV
         LzBeG38Akp392HaG++Jh3/wAMJVncGcXBMhY/sGKdMDQUrSueqbqa773lTpCiw/5dXyG
         Uciw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452757; x=1797057557;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/KdW2L5lZnbrQjnIC1INODxAZeTOOuPgV+ZqW6OEnKo=;
        b=Zbm7BqOrv3XNfHRP+UNhTTVGQ31grClgZfi81/GuzlFaSadsEVw2KgyUF25hGqQ2Z7
         fyl1Gkvb/rSFY7mUyeXTvUH1d9gOyKlfuLu4Truwl2WU+ux/Z+SNXOawVNpOuKC0eAgH
         I42qaGiUqPlVbdxha5a24RJk7p4kw3saVKPj3pbrndaoYztRchwdxQ5uRvZzrLmvIInb
         JZMzmIeC3aS3VO1s8AmYHq6qBzAO3lTQmQn273oPyK+3El3/lifQIZYr4Ske5W14L0fk
         zJqkdfv5Z+k4a+KUaKh9aIDpRnc1yB9a/Ot4ZXdNbVtPYwQyHzY+7Sy9I7sgXy3O4LCe
         XnTg==
X-Forwarded-Encrypted: i=1; AL+hErHiXtgTt6yBva1GpZmYsB/ARSY/3hSmHWyekH2BTjRTKrU4qfA87IiZweByFBB7US7rtbUluqFXuOPdlQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEqDlRJqqpK6vAD2ZxFpqFaFphXCq9VKG+hBGocHe7AbQGKnm4s
	YeUSlPs0slz+mzgNVJs4r/jZRUuH+UA0pOpS6iFwH3+L3S2UepXCDHGt
X-Gm-Gg: AZFdTZeTlyHWfP3SA/2Eq33zV7YQHVJcSkxCn8dCJfFp6/j36r6eVug6qozebyBHi0D
	8TX4keMEG7KBL1KAeMv2fjduk9oLtL9m61x0LMRiQ45upOTbh/ScpJTbbJm1rGiAB5Ov+wLoxwb
	oUTpTTBXn7nZbH6wRIKps3kiOj3wDBtzRSkUnIhpC8JurA1SgmDkYQ/sk35uJpJfJoSZ5/Bqug4
	5PGVfSR3LkQNTpPHJABKG9HhuiYFdH5BqViuqtWkOjCHFje0KejX8OHwx/gyB+PqAMCmjLnybb3
	RQkxR2nAlih99FS34820ro7uxnTkbL8WwCj0BhuVvS5Kgduwi98AZlE7s+HHdvCfgcmr4moG/zr
	tMqbD8V3lDZA3W0gLg9YaggiSq+uzP33I+zXzams/yZ08CFbKdZ6wH/quXZ0bnLAhfHAM06tIRb
	2RL1Ty7tT+/y7I8KNAi7BfgzhMMBO+jfJSSF0SImWIWdAIsJi/FEhNVB/NyldCp5DUrZXkHvxkY
	xpr01pDNevvRmcRROYrW4t7tSoeaSOhDm5jMMykVv3qI4nRL/gJzJcNIaU4p/inZ+WZ3spuyL5S
	SXmY5keE/waxR4oSN6oK8K5VaSHevxUpS+iVJilznKNyFcckYAo/tZ7B9zndhhQNxR15tDoz+Bb
	ER5TkJD/bOECRMqA4U8y1aw3G73l3qXIQJ1Oqruw=
X-Received: by 2002:a05:7300:8d:b0:376:5b99:a816 with SMTP id 5a478bee46e88-38751fc5b63mr4103167eec.3.1796452756579;
        Fri, 04 Dec 2026 22:39:16 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:17a1:4895:5021:5d36])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875221a4a3sm14754370eec.24.2026.12.04.22.39.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:39:15 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 00/12] pinctrl: Fix firmware node reference count
 underflows
Date: Fri, 04 Dec 2026 22:38:28 -0800
Message-Id: <20261204-pinctrl-fwnode-fix-v1-0-8589cbd35fb2@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAGWxE2sC/yWMSwqAMAwFryJZG/BTKngVcaE11YhUaf2BeHejb
 h7Mg5kLAnmmAGV0gaedA89OII0jMEPjekLuhCFLMp3K4MLOrH5Ce7i5I7R8otJK6dzkTdFaEHH
 xJPcXreqfw9aOZNa3BPf9ABoSAQd2AAAA
X-Change-ID: 20261202-pinctrl-fwnode-fix-464463c3a7bf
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

Several pinctrl drivers for MFD or auxiliary sub-devices call
device_set_node() or device_set_of_node_from_dev() during probe to
attach a parent or child firmware node onto their registered device.
Doing so mutates dev->fwnode or dev->of_node concurrently with sysfs
readers such as uevent_show() and causes firmware node reference count
underflows, out-of-sync OF/fwnode pointers (as in pinctrl-max7360, which
also risks secondary software node underflows), or premature software
node teardown when platform_device_release() runs. In addition,
pinctrl-da9062 overwrites an MFD_CELL_OF child DT node without dropping
its reference, and pinctrl-cs42l43 drops an OF "pinctrl" child reference
via devres while the device still holds it (causing a double-put and
potential UAF on dynamic OF nodes) while also falling back to the parent
codec OF node when the optional child is absent.

First factor out DT controller scanning into dt_find_controller() and
fix non-hog DT lookups so sibling devices sharing a controller's DT node
do not try to re-claim hogs via get_pinctrl_dev_from_of_node(). Then,
instead of mutating registered devices in probe, add an optional fwnode
field to struct pinctrl_desc (mirroring struct gpio_chip). Keep the
pinctrl core DT-agnostic by holding firmware node references in
struct pinctrl_dev and struct pinctrl, replacing
get_pinctrl_dev_from_of_node() with get_pinctrl_dev_from_fwnode(), and
releasing both references before freeing them on teardown.

Update all nine affected drivers in drivers/pinctrl/ to pass their
controller or GPIO chip firmware nodes directly via pinctrl_desc.fwnode
and gpio_chip.fwnode, leaving no device_set_node() or
device_set_of_node_from_dev() calls in drivers/pinctrl/. For
pinctrl-cs42l43, restore NULL when an OF parent lacks an optional
"pinctrl" child node, drop the manual fwnode->dev assignment so
gdev->dev manages fw_devlink ownership, and release its firmware node
reference when probe returns instead of via devres.

Dropping pinctrl-cs42l43's probe reference on return relies on the
companion patch "gpiolib: Hold firmware node reference for gpio_device
lifetime" so gdev->dev holds its own reference across device_del() and
for any userspace chardev lifetime (because pinctrl is registered first
in cs42l43, devres teardown keeps the node referenced by pinctrl core
until gpiochip_remove() returns). That gpiolib fix in turn depends on
"driver core: swnode: fix release with shared primary fwnode":
https://lore.kernel.org/lkml/20261202-swnode-shared-primary-fix-v1-0-7ff23caaa1ed@gmail.com/

Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
Dmitry Torokhov (12):
      pinctrl: devicetree: Factor out dt_find_controller() helper
      pinctrl: devicetree: Do not re-claim hogs for sibling devices
      pinctrl: Add optional fwnode to struct pinctrl_desc
      pinctrl: da9062: Fix firmware node reference count underflow
      pinctrl: as3722: Fix firmware node reference count underflow
      pinctrl: max77620: Fix firmware node reference count underflow
      pinctrl: madera: Fix firmware node reference count underflow
      pinctrl: rk805: Fix firmware node reference count underflow
      pinctrl: pef2256: Fix firmware node reference count underflow
      pinctrl: cirrus: cs42l43: Fix firmware node reference count underflow
      pinctrl: max7360: Pass parent fwnode via pinctrl_desc
      pinctrl: ep93xx: Pass parent fwnode via pinctrl_desc

 drivers/pinctrl/cirrus/pinctrl-cs42l43.c     | 36 +++++------
 drivers/pinctrl/cirrus/pinctrl-madera-core.c |  3 +-
 drivers/pinctrl/core.c                       | 18 ++++--
 drivers/pinctrl/core.h                       | 10 ++-
 drivers/pinctrl/devicetree.c                 | 91 ++++++++++++++--------------
 drivers/pinctrl/pinctrl-as3722.c             |  4 +-
 drivers/pinctrl/pinctrl-da9062.c             |  3 +-
 drivers/pinctrl/pinctrl-ep93xx.c             |  4 +-
 drivers/pinctrl/pinctrl-max7360.c            |  7 ++-
 drivers/pinctrl/pinctrl-max77620.c           |  3 +-
 drivers/pinctrl/pinctrl-pef2256.c            |  4 +-
 drivers/pinctrl/pinctrl-rk805.c              |  4 +-
 include/linux/pinctrl/pinctrl.h              |  5 ++
 13 files changed, 102 insertions(+), 90 deletions(-)
---
base-commit: 799dd936553182df5770dde7f38d94c8337df75a
change-id: 20261202-pinctrl-fwnode-fix-464463c3a7bf

Thanks.

-- 
Dmitry

