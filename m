Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797142515;
	b=n6c84aYTyZrXi/4OJNYSDhJN1bs7PVvpY2sBAkdyt+Q36f/HGocr6/Wri2koTCX5ZDHP
	 4C5JFvC77X5gr/xc++Eks0/t0zvdxL5ZT1cmIJtoidAENohF+Bj22hAu25rXPv33h22/V
	 BZNQ3DvHlgvwKS/WpvFu+9BuOx0BdNklEKxwX1XKx7LqC7JAeDfPa4BBQ+NxVRPvubflh
	 CzemqTg15gi16YteOku+SjqvchNuM1M8DdofVbzWXfV6UdRBCpOxfI+04YRW2Z22uCYKu
	 +U2MpOYcdqa+F2yXJkk0Vjs6d+hqiZgCM+sRcs7l685Eun4VLy3uVaR+j9OBp7mkoBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797142515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=KAwCQw/YR4C0ga9Fuc++vrOnj3Zx+77T28PT1nNPrjI=;
	b=Tj7wkg7J7kIBypLY2sFVw9aHtUqMtT6oV09Myt6RYzu/0lBlQEzu7ra2cjXb+DKTlN/W
	 Gar7yLFh0zGTF53CZLG5nebG9x0CVaGuaxqiXTKm41Yt63XYYnzdo20pycm+/dnQMuQ4a
	 3Xop/uZOhQrRqCwl9lQv/WMoxWwXtnTUDUoPEdy+P7InunbRLZg7PgAEpf2WCTVP7VAuz
	 fi/Y9I6NAc1023arlWFqs18shQtxpzAut3Y7AagQNxmt1vkj18c+dWEc87nQkhei/w2y4
	 3OBUXk+YGWgtleSwM09WiJT8LYDu5oVlwFfYxPHTtzBiPoGbIPexMVN+FFnNvIEIH2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fp8bHiUs;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE30E606A32D
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 06:15:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE30E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fp8bHiUs
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b546061d58so5485716c88.1
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 22:15:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797142514; x=1797747314; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KAwCQw/YR4C0ga9Fuc++vrOnj3Zx+77T28PT1nNPrjI=;
        b=fp8bHiUsStHt08ubS/2v62Zx0zJP9DvMONCddDLxZ0fpLJ/3tL1Aq8uKXv1HDonVCX
         iTsCjPtaNECE5lFa4wjSnwF5SGnjQFLQEzJo1C/3cCdri8dNCSiudgazX4BbMcJ9Bcc6
         cFSwxVL8mMeZwLRpPW2bNsUvaUQPqPP1QcjfnP1RZLvEdYHJhR2tGoL5hYJtQysEjwsN
         nrdgwtlrrCjjdDKHrp2UFHfqVAr7boy2yIL2AGo93EYHnwyhrKi+Kdwsw/FYa1/ao4Oq
         m4y+CKfNBty33MKNPm0GBZ490JRNZmxq7Lsrm1Xsk+Wls4oXjn+y7SklwpsgCjX32ntz
         R4og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797142514; x=1797747314;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KAwCQw/YR4C0ga9Fuc++vrOnj3Zx+77T28PT1nNPrjI=;
        b=jMtNUYqqLATIWLvuIbNXxohiWPq3KiopW4RS5lGDzWWMTvjFVX+wsyM/G9WBS2YGxP
         O7zmwJw9WSlKt+KqfvRv0Wn5koDwzAWpkurPZCOmyUnWJcgfHCJH3OV1J86vA5RKpXeA
         RygJceDDeojvoZI+yWmQxfY4WvMqMRVb61Pt4q3wCh3FEWnRUxPG1h5d0zZuj6Hg2rph
         rEHEBrx6NmR5TKIFUjC/tNqvtQXbbdlPwrDQp2MwLNKYAo1npukpzZ6f0Hf4UKH+Z5ET
         pgRuUFheTX+iBvqciILWKzsR+Z78zc2iqQAgAE2G2zhHWR28r27le8hk8s645eK9yS6V
         uFrg==
X-Forwarded-Encrypted: i=1; AL+hErGEFQxturLmmxSB01JFcszJ4Hr6e6PhmbVnDN8Nk6O/fXA2mcWm1i66imfedd96IZ1RFajSsyWS5gzlrg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEWMDOVj81Gd8U2TbBfZ1t4G3dUHtxOkFrxra62SNdevgm4Qz0O
	7wAGSBpueO8EW+MO76JRmtv7TQ0szA6ePu2lJuQQH8A67d+0gURYbV+m
X-Gm-Gg: AZFdTZctNI2MCf53UEBCIzvAm1lpb3hEyW08CtSXgzXZ6ijgClggP8ywAH5y9PZcTww
	vwG7fzuxlVJKOq6oAJDMJmPCAQbamiJdPtpglDN1nj9CWsxAB3NomMnAo/V9lb7br44zkf0v8uQ
	vxguOaUb5KbSsfZnBHEwuyWR57FtX9fhx/+QzoPR6RS5HYZmP9AHS2ktumCQN4vaGGLREl6F54c
	VlAj/1dyFA4aHmj+LeO26/gByEVvQ48qwHNpsFt2nPp9wRKdxOHARnYhKTcnVGei3oGqdF3+5vN
	AZdI4yidStFbdtpbAbvyA4wSGimsgwNxvCkhqzMpPsAPzLETswA5HrG+j8kqM5std6GiZ38NxsY
	MCZRjtrq0oXSIoF6Gs9RmGer2IMI7/jpOGaxq1r0gavX9qIC4EGv3l8BsZw8djUBl9Cl9ddcaCt
	2OPlyIcClRc6KC2Ww1ZF2j07cwl0GTuO+ZvsQFSbrg6P1CabBneIQErELPxLhtFJaNfz+AFD1YM
	IF9rpiENuBrYmyMgUTK1OSoWOOX9b/9Qj5QNXHjiUIEDJyVgunxhZpSLJQ2WWIscYN6VogHNXGu
	nXo7/FO6QiUo9ACE/oYP6UOPTCp1ZiUVAYd8YKYsjzD4pbhRdqm8k3xjPTW3SNm8cvxaQrMtPrb
	YLqZJpdhLDCiBcjwjiXsLJ2iXdq+dUNnDBV2avQ0=
X-Received: by 2002:a05:7300:80d6:b0:385:c28b:a4d5 with SMTP id 5a478bee46e88-389fc9372a7mr3749349eec.17.1797142513926;
        Sat, 12 Dec 2026 22:15:13 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:97f2:a752:4e34:f621])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76ad6d9sm22145242eec.15.2026.12.12.22.15.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:15:13 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH v2 0/9] pinctrl: Fix firmware node reference count
 underflows
Date: Sat, 12 Dec 2026 22:14:49 -0800
Message-Id: <20261212-pinctrl-fwnode-fix-v2-0-f5c24be62f67@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIANk3HmsC/22NQQ6CMBBFr0K6dgyUgujKexgWtExhDLSkragh3
 N2Ccedmkjf5/7+FeXSEnl2ShTmcyZM1EfghYapvTIdAbWTGU15m8cBERgU3gH4a2yJoeoEohSh
 zlTcnqVksTg7jex+91V/2D3lHFbalLdGTD9a9d+ucbbmfQPwTzBmkUBXVWck2L7Tk125saDgqO
 7J6XdcPKcA0UcYAAAA=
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

This v2 series rebases the nine driver patches onto pinctrl/devel,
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
 drivers/pinctrl/cirrus/pinctrl-madera-core.c |  3 +--
 drivers/pinctrl/pinctrl-as3722.c             |  4 ++--
 drivers/pinctrl/pinctrl-da9062.c             |  3 +--
 drivers/pinctrl/pinctrl-ep93xx.c             |  4 ++--
 drivers/pinctrl/pinctrl-max7360.c            |  7 +++---
 drivers/pinctrl/pinctrl-max77620.c           | 13 +++++-----
 drivers/pinctrl/pinctrl-pef2256.c            |  4 ++--
 drivers/pinctrl/pinctrl-rk805.c              |  4 ++--
 9 files changed, 35 insertions(+), 43 deletions(-)
---
base-commit: c0bfcf2e2b6af52df7b28ad3ba5b63b42cddba7d
change-id: 20261202-pinctrl-fwnode-fix-464463c3a7bf

Thanks.

-- 
Dmitry

