Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452767;
	b=V59a7OPrLyOGqfawlGWpMxZR04tP+kCVcQf2mBOv+V994np0Md1pm/M0azRjIdrkdH/E
	 12IQ/fMtbTiyy9PWH0NW+ljN3JhPJrKVzgkmKjj7m0e1IRXNGnS76XLzsKVxdaDVtW4T3
	 ImphVJMGojDBksH0cxpXyf68ijdrUVc7cczwE1VT9ySkNpm8sKzV0kXApYaqXOmoLR/sK
	 vqIcSjZdz58Qa/xil+x8jV/Fi6uGJvx1l9k/0IDipyDHPrBSktr9Jq8+zqQr/JhSgf//N
	 h+kl3t6/JHiImvNBv4n3vy/9o8KqltfAmujOV6xdYY9jzcabW/Ewilf/OqGi+vS9Lxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452767;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=HhsAnx0TE6O3anpVcdIaH7MIv5lbtbwoZ1IRyPuw8SY=;
	b=Z07/9q2DV/CDQRbjQ1Wp/Vtx1oAJskhCsGf0J0YslmPT5RCmMqNvySI0qoQfBSqAMcJL
	 lw/uxJUSSQPSbKXva3YRqHXDLw+6F+CJ5KdHAuEkZQDjp48otiqwBEu7xo83RL7Ltw7Lm
	 nIJdN/6ZdVEco4UbgBKsI2RKthVx6m66U+wbw+0D2/2XEfef4uBjoSYCXBCTiBOkowDdL
	 ALyYDvP51vvc2j2Q10ja3jkFOv1PIv/wgH0iHbwX5ZdiBHaBADDscBmAHL1LZsDJ4mSrC
	 /Ei2zVVrkh6Vcr15XUhp1eXmRnvBQ+HsxWd6TeJarwwEfO7Fs/dsNzkw6Ex48nl99Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ogXZ5Bv;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A8CC606A33B
	for <linux-sound@vger.kernel.org>; Sat,  5 Dec 2026 06:39:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A8CC606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ogXZ5Bv
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38190551625so2015151eec.1
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 22:39:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452766; x=1797057566; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HhsAnx0TE6O3anpVcdIaH7MIv5lbtbwoZ1IRyPuw8SY=;
        b=0ogXZ5Bvv88aNUJrf7hOzxQBpwSFVuu6avQM9M/FQI16Xf5ktQzB3J11wVQr3m4+H1
         mZCmpNxo0Ir4qC7vj3rTvUoPoHiJUtPDA86FCG7bn4WC5meolfFDb94lMiO84irPe1M3
         IEsnhyHg9NMqNNJBAezr0s2gQ0llFDKdxoIevCD+3rKQWnO/oxZSCA28CkauLy5yXsfl
         ndMvN8o+h5Jir+dIcTgopw1iNayZm6UQldruxI5FgQdciERzdNqC1E3t5uGoZVjeLC1W
         Hoq9bDjgATAsouN/qaQJpvS7k40Gio4WBRxHbD+Yw6fNQtUMszwYCeenimQnP3Oa4mTa
         9tQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452766; x=1797057566;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HhsAnx0TE6O3anpVcdIaH7MIv5lbtbwoZ1IRyPuw8SY=;
        b=k+uAVxXsRFiOQR9UPpSWUJ+jYNgsvyfssiVdom/MsXR49UwQQ+wkNn6gnvccGvAdQf
         wGTaN7NZxpr4Dz2KohmMcxKkliEeywCvJB1M1e7XAQsDjOB+hufI6cXJo6rjZ/tBmEOp
         d2o/15I6QDt/dxZJ1bdxa0+f05pIPyrjk07Q0HoY5eHnR8CGLgKyFzbsyMMKIZghz8ga
         ZsL3FGB2gL3jiK2htKcqCx/wJ77vdBxBtrxwH7szps4uaWWliLTEgCfGUUtnLdzvILW8
         q5yuIFjYsU5YS9WhtAdnCv2L7cAVcLW9vU5rStxxLJjwCza7fubwawlkouV759ifrXsw
         Ptpw==
X-Forwarded-Encrypted: i=1; AL+hErG5ZLyNtNp2c0MJOhLb9U75R207MFbbGcI/+VnTFZcKPEn7cIGtZMFyPXkuOMB1bdaJRLVYNWJSWOUYdQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uF7K0hLkVlb4eRbd9IPRjk4nxz8I44JykGl/yP8+xSWmrUEFJXE
	gz3Zs8bEKYi0GS2L2Am1PBu/PWsjWpnuyXmGu1/SlDaPVJZKOJBYH48U
X-Gm-Gg: AZFdTZe9CO1buSDMpF7P+ZWkHwLzSviQLE5aYT/yzCiAMA9S7cNfIp0U7M0QhLBSku3
	q+b1dAMdyz69nikFITZNIwnpNWlyZ7JBtp39kFZGVNDf/AQIhpbYiRWguXUIx5NySeLwGNz4Ubr
	tUYYhTy58VaZ3lW773k8kRTFuuf2KhaHGTSHMhp4ZUcaEXo03WlDLM+y5JYP8/29YsOf/CQL5bi
	UJ4KomljoduUvZfu6G2Hhstua1OYPIiq7XsaIXgYbg2woYNx6Qtjpyo9RQULm+cjygsb4DSX9/i
	0RjsuRlutaw8k+o8Y+AX+urWnDarD9Oace537WRrY3B17EVDQoXcb8vQ/W12H5Y3eK37Lpk04ij
	n/5STaKqWoU6+l6sBNrGSQiMbOmIedBhdzswjkXhyKBu3Sv7wiT/gTUHHK8DSb2yiI8hCecsCI8
	GvYsyO/Z02001PpCwPXKkSXjwUkmVxtRLU3qRtgwJ8KneCnkuRyTKt3SfSoAFxqXHS2zKtzeNKO
	msmVrlTD2LXTZyf6s/7HfD49hbW5NKT4SjOMaeC58Bz5wP8k1p0afrKBiC7aga+6oVn1fTL4uqm
	cQ94jZ1T7vReJvhAB5po4yXvtD7HqcqUCNGTcAA1Te5vuuMlSlqERRtBd7BAVW5dfHQg7UFPALJ
	uoMcIiKXY1xcEoDknQw==
X-Received: by 2002:a05:7301:1402:b0:36e:b3e6:ebe7 with SMTP id 5a478bee46e88-387521c9ec2mr4271092eec.26.1796452766486;
        Fri, 04 Dec 2026 22:39:26 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:17a1:4895:5021:5d36])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875221a4a3sm14754370eec.24.2026.12.04.22.39.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:39:26 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Fri, 04 Dec 2026 22:38:34 -0800
Subject: [PATCH 06/12] pinctrl: max77620: Fix firmware node reference count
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
Message-Id: <20261204-pinctrl-fwnode-fix-v1-6-8589cbd35fb2@gmail.com>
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

max77620_pinctrl_probe() attaches the parent MFD device's firmware node
to the child platform device using device_set_node() without taking a
reference. On teardown, platform_device_release() calls
device_remove_software_node() and fwnode_handle_put(), underflowing the
parent's reference count and prematurely tearing down a parent software
node.

Drop device_set_node() and pass the parent device's firmware node
directly via pinctrl_desc.fwnode instead of mutating the registered
platform device during probe.

Fixes: 2df723d49cda ("pinctrl: max77620: add pincontrol driver for MAX77620/MAX20024")
Fixes: ce852837335a ("pinctrl: Propagate firmware node from a parent device")
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/pinctrl/pinctrl-max77620.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-max77620.c b/drivers/pinctrl/pinctrl-max77620.c
index b181cde6d7c5..27e0fe9adcc9 100644
--- a/drivers/pinctrl/pinctrl-max77620.c
+++ b/drivers/pinctrl/pinctrl-max77620.c
@@ -554,8 +554,6 @@ static int max77620_pinctrl_probe(struct platform_device *pdev)
 	struct max77620_pctrl_info *mpci;
 	int i;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	mpci = devm_kzalloc_obj(&pdev->dev, *mpci);
 	if (!mpci)
 		return -ENOMEM;
@@ -572,6 +570,7 @@ static int max77620_pinctrl_probe(struct platform_device *pdev)
 	platform_set_drvdata(pdev, mpci);
 
 	max77620_pinctrl_desc.name = dev_name(&pdev->dev);
+	max77620_pinctrl_desc.fwnode = dev_fwnode(pdev->dev.parent);
 
 	for (i = 0; i < MAX77620_PIN_NUM; ++i) {
 		mpci->fps_config[i].active_fps_src = -1;

-- 
2.56.1.987.g2ec0ab4260-goog

