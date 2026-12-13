Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797145164;
	b=DO0NQVBm6nGuadU7pNcDvy6yUIoBYKaSwBiZN+GiTxjC7F7dkv7+1/oQhB8Z9OaqCYo5
	 NW1WCaWPQQ4sfbfVyehjIIJgpeV3wb+cV3+q8FJ9l+kRbzco5OrlPA7cpePQcTdVBspHg
	 RrqzZ/MdYzdWnMWWl9pIe5xiHbpC1j0iucDsrDDYmf7F0oJ1IdqVApUaVI7TtFqNk9lFH
	 W9N6HNN/lkqMKVbr+5PIG3elGxQXvugDMwxk0Cw08n4G9tQuQyTR2cRM+L0lBxQyCp0bm
	 Z/v7E/h+h1NDfWgtWqLQa7gzbuoLSacepTNovSUlGiCQUc9JT2R7mqFZyiZiGX+4Uow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797145164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=X5cNtrpLMvZXOGPiAQJ/JCvgkZI/hFSpFeQufBpX0EA=;
	b=nVS07olt44754SPFo9JMD1K+5WdQqD1j1Vt6sJgjoKeJulF20+7sRxdednAi42cB/VKo
	 98LKuyNsDaaeRD9UWub7F/smMGWRK2jxlHWmHYQZHIN4wAT96+/Y3+2gKiG1V1DoPOik6
	 dCKkR38/w2Q6/G6h7v6d6ltgCeLVFIA7MU/oJpGF8ganwnEKuYtPCr6uyOwl5m0CR5alv
	 kCMfQu7ykdM6EquPZr6hCAVLQRLQzjgC5BGJtKJBsOH1PEnewvy6lb8hvjWIaXokgN84P
	 RdRcNjnIAFMMe0l3ze0J0wngLkc06cnZmQb0rQswdifiNsI5rcyO3Kf4FHgpTvcZ+DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sedNfDMI;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE547606A31D
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 06:59:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE547606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sedNfDMI
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38431138772so3167822eec.1
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 22:59:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797145163; x=1797749963; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=X5cNtrpLMvZXOGPiAQJ/JCvgkZI/hFSpFeQufBpX0EA=;
        b=sedNfDMIDnkDUzduyGHlfSrPiwqqEFi9ePxGvdNfU7kUS/cKobzbYNMtoVWKUMQtYt
         2Uh1hMLg86aD5BoQCpZWaezSM1PoleM/mzj/ZHXrtLM3RRPN+JirFUJIiCm6yO6XgG/c
         x0VMc9BjUavtg3OHJs/gYET0+mAwK6/P/chQnsnZRrzLFk4a2KaCU7A1K/onTpN+fAqF
         1lMTdwcSa8TLBjCBTwV8RMXjs6DJV9MzqbjLRyCchc6kLkLJU2IBekKi7r7kFfUbPBiW
         LnKzwraid4Q5UINrIEN6313xtinAX6CUu/GVy1HmARkAmcg17eIe8sj2l0wy1UY2ePy8
         E/XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797145163; x=1797749963;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=X5cNtrpLMvZXOGPiAQJ/JCvgkZI/hFSpFeQufBpX0EA=;
        b=lRZs55H4/OxqMQpSf7yCdiDzlA1M/+h40vPb0sZ8wX4AAW1w+pFlE0SIalezdzNDhN
         0LWFVlwHzuH6bmzrdaJ3JOAkKpApodV142JzaSG7+EnoBL6rSgGoPJlJSC2VMGNsx5vX
         3qZz6pD/lBVg4iXswfFNpezt2w+WbbN63LBywMwDObmp3967JRfO7i3H22gHzgfd6GRU
         0unQjgit4avSlVKhwiyv9nURwRQohVnFc+mfbKqPaT1Swv5OkENSP+uqBf6k90G5fN27
         pyaytZjWw1MhaDbrK0AdDPzuQNMu/yS2KWRy07SSlprrHZq4ueODlHvsEMTEOI1WWtSI
         0Tww==
X-Forwarded-Encrypted: i=1; AL+hErFzIOBrDAoWINgtSuS0ZlAZnLfCwkZmjNNfTO1g4iOYkJzL5PTv+6kNxh3RWCzic+5vv6pn8d44qv+GPw==@vger.kernel.org
X-Gm-Message-State: AB4q+uE7R0IrFfOaYZIaAo/WfxaMdTq727Xw5329r1DiMjqdfbxLCjTJ
	Ko+eMb+A5w3OpH+5hSCYLGK00aujF7K6t7HR9wFdxmpJRBZliSdL5r86
X-Gm-Gg: AZFdTZctagwwBJ7feiM2H0qedsW8G2V/ALQWr9ntSobNoqc4jITaA3ZHYIbH9suDq27
	SAsC33/tRMutJFDsbJS3Hv6mt8E3Vyz23+K+3vWZBYDdNOtqg0ptbd4ccMRrjqMUA1BjcSH5PRV
	wGVKdsXK3Rlf485PTvsOT6beKqVVntvkR0uA+0IACD9wv+COApN//+KP/ara1XUbET2hznAKQzG
	Rx6f0DScVYAORdDJtSxi+V/zqleJiAlGowCpT7xq/JbLOxG0B39rDwSd8ezywUy/bpdPHnzNjOY
	xcFKdHn55Tj87ikYvbxkJpX/PmVg9/PgHisQKiMxUXqnX0W37PI7GS2J10jF/fjGYnwzD5WhcEO
	d4epLm6ZkElBby1XaDxH/X9PR+MXX1HmOK/aq52s67jJygfwqjALEjBZzyOs7IT4zcIX2EhRjcz
	H16RkXq6/4WVaB17F03OeZc41ervFPYE9SP0ToJBaPOQoiWE9D295I0XY03sy4ztRaxx3t01Cql
	6Xjf8/UdsvoBXk2lx1wMFjGH68n1J82AmLCuzrbls0txds+a4OtQsOU8jgXzA6VoB6FlHJCgPnA
	BeW987jtanXlI0Z752grXkU8/hjBb/+QYBNftoSq+eDs0mLaFKLasRuUl+EvLa6axWW6vXC/egH
	ys3R7T9p7Z/1sA3x3xQ==
X-Received: by 2002:a05:7300:7c02:b0:376:b957:c08 with SMTP id 5a478bee46e88-389f636f67dmr3882687eec.9.1797145162537;
        Sat, 12 Dec 2026 22:59:22 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:97f2:a752:4e34:f621])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm16782333eec.26.2026.12.12.22.59.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:59:22 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH v3 0/9] pinctrl: Fix firmware node reference count
 underflows
Date: Sat, 12 Dec 2026 22:59:06 -0800
Message-Id: <20261212-pinctrl-fwnode-fix-v3-0-17b2f02d030a@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIADtCHmsC/22OQQ6DIBBFr2JYl0YB0XbVezRdCIJOo2DA0jbGu
 xdsmrjoZpI/+fPeLMgrB8qjc7YgpwJ4sCYGesiQ7BvTKQxtzIjkhBdx4AmMnN2A9dPYVmENL8w
 4Y5xK2lRCo3g4ORXXG/R6+2b/EHcl50RKjR78bN17s4Yi9X4C9k8QCpzjuqxPUrS01IJcurGB4
 SjtiJIgkB2i+PtjIBGhS0mYUJxoXu0R67p+ADfJAeYJAQAA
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

The first three core patches from v1 (adding dt_find_controller(),
avoiding hog re-claiming for sibling devices, and adding the optional
fwnode field to struct pinctrl_desc) have been applied to
pinctrl/devel.

This v3 series rebases the nine driver patches onto pinctrl/devel,
updating all nine affected drivers in drivers/pinctrl/ to pass their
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
Changes in v3:
- Switched as3722, madera, and ep93xx to copy their static const
  pinctrl_desc template into a per-instance descriptor instead of
  mutating shared static state during probe.
- Link to v2: https://patch.msgid.link/20261212-pinctrl-fwnode-fix-v2-0-f5c24be62f67@gmail.com

Changes in v2:
- Dropped patches 1-3 (already applied to pinctrl/devel) and rebased
  the nine driver patches onto pinctrl/devel.
- Adjusted pinctrl-max77620 context for .owner = THIS_MODULE while
  switching to a per-instance pinctrl_desc in max77620_pctrl_info.
- Added Fixes tag to pinctrl-max7360.
- Collected Reviewed-by and Acked-by tags on madera, rk805, pef2256,
  cs42l43, and max7360.
- Link to v1: https://patch.msgid.link/20261204-pinctrl-fwnode-fix-v1-0-8589cbd35fb2@gmail.com

---
Dmitry Torokhov (9):
      pinctrl: da9062: Fix firmware node reference count underflow
      pinctrl: as3722: Fix firmware node reference count underflow
      pinctrl: max77620: Fix firmware node reference count underflow
      pinctrl: madera: Fix firmware node reference count underflow
      pinctrl: rk805: Fix firmware node reference count underflow
      pinctrl: pef2256: Fix firmware node reference count underflow
      pinctrl: cirrus: cs42l43: Fix firmware node reference count underflow
      pinctrl: max7360: Pass parent fwnode via pinctrl_desc
      pinctrl: ep93xx: Pass parent fwnode via pinctrl_desc

 drivers/pinctrl/cirrus/pinctrl-cs42l43.c     | 36 ++++++++++++----------------
 drivers/pinctrl/cirrus/pinctrl-madera-core.c | 10 ++++----
 drivers/pinctrl/cirrus/pinctrl-madera.h      |  3 +++
 drivers/pinctrl/pinctrl-as3722.c             | 13 +++++-----
 drivers/pinctrl/pinctrl-da9062.c             |  3 +--
 drivers/pinctrl/pinctrl-ep93xx.c             | 22 +++++++++--------
 drivers/pinctrl/pinctrl-max7360.c            |  7 +++---
 drivers/pinctrl/pinctrl-max77620.c           | 13 +++++-----
 drivers/pinctrl/pinctrl-pef2256.c            |  4 ++--
 drivers/pinctrl/pinctrl-rk805.c              |  4 ++--
 10 files changed, 57 insertions(+), 58 deletions(-)
---
base-commit: c0bfcf2e2b6af52df7b28ad3ba5b63b42cddba7d
change-id: 20261202-pinctrl-fwnode-fix-464463c3a7bf

Thanks.

-- 
Dmitry

