Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797816231;
	b=nXGMw+3cCzNCgSVZwIsn1ftyHgj3PFaoS++NOP2ydpdd5Qvb1/kmQ77JwRyxxQC5L2W8
	 0Hd+w7NJf761tiNkX/MKPMkwluNGoC0Ev1gJfkRnm9GnEvEWlFMC/k7oGQ14+ZyS2htwC
	 4nyWJ6VEltJjAcySQ/foSKoeDPUgfVQbqhlBvxa4qXdn/tk3EsU3h/1FQbQ/XWmn727hP
	 QJWO/vabQ+uOB8ECXfOUgty8nrXdT5hFUXjxh5SZpLJ7loHwTYroW6lwPeodQvkzlPkAw
	 hWWG5narQYs6UIdCuKFpSFwD6VpZoHWLUvQZxD61qE0ayk5iaL4Rcci3W3Tj/+gfzcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797816231;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7UsH08e9LueBFNmmifVPPzsu7B5rTPQubM8FFuuLy8s=;
	b=airuR6osO0nxonhUpSgHjDFlzf28KfZGhQaKReXoL5S1LyciBf6IaJD/icGJf2bQNoXt
	 MnOtK+x9pjomW8hpUR2q15eWPvwZ1Tk6uQVrC/0X7U8mskhGhQqOHw4pXAYHgFK8yrtWs
	 9h27cvOnFoUN/PXgImjinpNqjTZTdugqLWd5NMPTiyopelB/wi6Q32jhhUl/uox8dlf2N
	 9kr+XpbWQzeaWwe9U/Y8FA360kNRyFrAVpqvcuNImgy1fcz9hBu1IoYzPKCCKBKEr1ZpB
	 1XtMGJDWTtWYfncUWBs7WdD01sD2whjoQVkhkIL+r8mLAeaCNsFfJ6pyoMOIf/nS9kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hp3Io0j1;
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2AFA606A335
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 01:23:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2AFA606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hp3Io0j1
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-92478ee798fso12266146d6.1
        for <linux-sound@vger.kernel.org>; Sun, 20 Dec 2026 17:23:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797816230; x=1798421030; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7UsH08e9LueBFNmmifVPPzsu7B5rTPQubM8FFuuLy8s=;
        b=Hp3Io0j1DChuxHA7ogLIP/IdxxkvVY9qBgONUxfiVEs0XbqJ8/nBUbHfVG111alwJ6
         1YLJEqQLOtWZ4IlnWSA2tT/poivqXSk8UuKXeiTgWrByb3TgjU0xnxplPCwTDqxiZ0Fe
         oh4/4cKYqst4Pfx/pL7uhx/oC6fHpqdqOJmYfKXCTuyeLnWq9APZVAGm3E7wPGcmyyZO
         uUxHi0374Aynfe/hqPT/h5p/vc56vvYUOk8NL5sygWVdJitOtODmhyxInvHmmpToswMj
         tXHLS811zGop/4G2Jp5ZWaRJKYzvw4nVREvyophLFep8bcqCc+f51bf04dqHj6aQif/1
         qUiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797816230; x=1798421030;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7UsH08e9LueBFNmmifVPPzsu7B5rTPQubM8FFuuLy8s=;
        b=ARmVv9VRqRpTDAy76RrQad84A5QR/nGnosbNuMEUXiv/KmVIJci8ZqiXbdwKdudqWR
         k363wy9woR227GOZfeeKXDROYXhWEWp+5evxrk4H6u2n27glgH6o95jRnGhMLrJhGdr0
         t2JbCU+RGT5zhSMpkHfw19vKf1ZVcR4E5mfM0/x+WSRXduGN0wTvbcB9j6dbEDkt6+g7
         bGDtmdZ6EYxTfx3gVSZl/smFsmMM4ogn9EI/paX04ntOuec1k5uE5iLGjNB/MDRZfnjN
         oUISKmnpdboqAwz5FzDxCdLP024mtcgza2y8p7EkF3jzROD2br8aLlob0LjP3j3zLRR1
         twBQ==
X-Forwarded-Encrypted: i=1; AL+hErGQQwcoqzuzBcDKfLF5mE4zQjXMVcuwJ8erunMmd5Dp42izzMqMNwtBNopc2C3bJhiq+mEONCuEEHHXLA==@vger.kernel.org
X-Gm-Message-State: AB4q+uER6LM+0oBGuSx7hdmRrK37IkZ1wDZugylsTB/VxTY+9Epw8Mcl
	ZFKYDG+4v6NDCpetGH4XCVUf26DnS/BtxQ6b8nLKkqiHNS+tuIJzRYIN
X-Gm-Gg: AZFdTZdzsMUbZJ0cC6jkakZ41tqVGce+RztFLl9jzeQmLoSvxsNVGt4Za/qNpEM7gDD
	udh1y00Use8r1DgHJ1ToYwJcy7pWKTv1/Za9Djadbw3V+gSdRIpC5nP0hJq6QHwNl4EGaRbMgw/
	Hj21CgNu4JnELvQTg/ynjtduisKFbssi7BW+Gs66t7ObhSYoYZoeX1eTRGH64YqRezdG4A2tB9m
	FtVJTdvJiW1BYSw5IJsUN7eLk4LpFnzwarQmXlLvoA2QXbfbuissfopRWtwChq+BYAFgdxTHoYw
	8l+vYuFTVbdndIgY7yiopTziaBAgTYi/5+GCqoC53qf7OXzfebBwxV+nwcDyv2WR/E4ZARuAI0t
	YYh+1tzUSCL0dfTNczgIZ5bAGRR3TCT9BZKGZRAk2xIyLPnNdnGG9Au2LiX6692esD9Ogt7iitl
	oIU357yboRWEfctY+Dcq3N3ibKYf/O4ip7hfpEEoOEK6rsgCd4MdxBATgoteMbC32NQLr9Cz7NE
	y2LfXF6m5kh6p++de8atV+N1hTUISjmtYrcEiJIjxu/b5/G7X5NfV8CduVLA2reX6CWf1P4upcd
	rhnCdBEftWxinys47++LpAORLYIsMI4/92wJ9WHpK/5yqvlsgmpiiB54RssPfdu7SuLvmt7SN/G
	Ibi1WBYVPPdc/i5/Ieumz8loFDni65g==
X-Received: by 2002:a05:6214:1248:b0:921:7815:2632 with SMTP id 6a1803df08f44-9246edc9458mr104943516d6.57.1797816229963;
        Sun, 20 Dec 2026 17:23:49 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246edc5b2bsm42546856d6.3.2026.12.20.17.23.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 17:23:49 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: linux-arm-msm@vger.kernel.org,
	linux-sound@vger.kernel.org,
	Yifei Gao <gyf161023@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/5] slimbus: qcom-ngd-ctrl: Prevent manual unbind of the NGD device
Date: Mon, 21 Dec 2026 01:23:33 +0000
Message-ID: <20261221012340.24138-2-gyf161023@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221012340.24138-1-gyf161023@gmail.com>
References: <20261221012340.24138-1-gyf161023@gmail.com>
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

The NGD device is created and used by the controller driver, which
keeps the SSR/PDR callbacks, the interrupt and ngd_up_work active until
qcom_slim_ngd_ctrl_remove(). Unbinding only the NGD device through
sysfs frees ctrl->ngd under them, leading to NULL pointer dereferences,
and tears down the QMI handle without ssr_lock, so a concurrent "down"
notification can free it a second time.

Suppress the bind/unbind attributes of the NGD driver.

Found by static analysis.

Fixes: 917809e2280b ("slimbus: ngd: Add qcom SLIMBus NGD driver")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yifei Gao <gyf161023@gmail.com>
---
Based on linux-next.
Compile-tested only.

 drivers/slimbus/qcom-ngd-ctrl.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/slimbus/qcom-ngd-ctrl.c b/drivers/slimbus/qcom-ngd-ctrl.c
index 9edeeec14..bfd7084c8 100644
--- a/drivers/slimbus/qcom-ngd-ctrl.c
+++ b/drivers/slimbus/qcom-ngd-ctrl.c
@@ -1847,6 +1847,7 @@ static struct platform_driver qcom_slim_ngd_driver = {
 		.name = QCOM_SLIM_NGD_DRV_NAME,
 		.pm = &qcom_slim_ngd_dev_pm_ops,
 		.support_driver_override = true,
+		.suppress_bind_attrs = true,
 	},
 };
 
-- 
2.34.1

