Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381286;
	b=VFBxwvtocCfzIjcT6A0RSJElIUD7ja5DeeTo+8pzQtiF8hOZB8CPzkncQ0nMgAPm+w2L
	 JHLj855rtjyUBsACk6AZSjnZMEY9gvFlTgFprf0BPK+bU21YWv0YlPGMkfgpFCyCoegDM
	 AcTYwwDFB08ZMxXkdo+JxAc+szP79RNWFN848/5ThoJEV82kKo2m6h5u2ZKmDbUYh5194
	 1aQg8Zyp7AZaBgZfK/FM1eDi0+OadM70sFz3/Jgrsh2sWd1RhXLGbedVKKRbBSAmxnmIC
	 VN3nh6CWQX3kKnm/QxzIyr4r9sRJjmynXk85h9tudASnSG1/Ilj+/hpxRsMKQOFtITQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=v9UgCa1Q7vdg7/lcFsE7jFFOY+JmCWLTtEo4OxnSBFA=;
	b=K4lzZDVOArKX1HHfLF2R05GgEoreqKBgMzntICvHaIn6Jgq9Mh2fDuTnDbrfRRTucnnb
	 U0yl03DTY3mzyAMlHUXMcaD+RbFQ/mIgaLowiKQm9uWUps9DmjSXCkkT41wEaumCjzZXn
	 Pji8wt9RPJZ+DfXQmf4xrEB54R5vjanOZUYcyJjzc14f1Hv5rAvvsFiB8hNSqEJgLMmEO
	 XrtmZn4mwIVdPdi+Q+1KhSwCgL3y/CAwign5XsrVM0NeOILX4DAFd4ZyaV8wlZ+LTlykm
	 6vzplRXqL7p9N99dSWL8K2gBRHVfUF8eAvKvotWvyC41sju/haGMIUrqbyYWW+tZ+5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=AbvVnQvL;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0335A606A338
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 10:48:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0335A606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=AbvVnQvL
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so6162755e9.1
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 02:48:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796381284; x=1796986084; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v9UgCa1Q7vdg7/lcFsE7jFFOY+JmCWLTtEo4OxnSBFA=;
        b=AbvVnQvLPURnfvrnpcYiPu17zZ1qKTpU9QtjUVOqFrD6SqAspUNaVmv4fB4KL7JUDW
         YR+OkaY1kdcXBN3fByoy5e9ldid5AhDaHdxb5ytJfuAhd0riiLvr9qsAXlCBfUpIeWIw
         /53aqO+gy9kvkanglHnXFt+F9cs+YUSsITWl7U4KKojAJKfnkquyjehVJgNjeOizwBz8
         EpEs+2f1K/2iH2yEqJjqnTjXGoFOhLZN3V3HLv6gHsLRsBShbs62fWU+WjZdGeL8pXWE
         QzPC45JUIkgwP2tyxdXxZI6YxOK5NFtLWHZyaMibWRucAgT6sX3YvLKH41fWSnagFnvI
         JaUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381284; x=1796986084;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v9UgCa1Q7vdg7/lcFsE7jFFOY+JmCWLTtEo4OxnSBFA=;
        b=EZLLWwdjbaCDcg5NvTIoq8ixkOsAcNlmg6VW02jrh+nbNotZJUAliYpmPaPvMmolUt
         Zac8wSXx9CHNdM0HBPJhpCAYkvCp2XoG0hCUqybRMe5vFp7qjIgD1OdYdqruq9uUne65
         ofV/cntB5aSPaeeVdSc7iWLmsJqWA9Qtrarq9qMbVfyup1eeF9hI4l/173oegvORC3XQ
         +WPwf90r1Yvqi1pNR+Q+ThItYSBHQtLc8+1FraHDAeciJ05Vc/rgyiJ2RW29FVfHc8l5
         7+ZUcTexwIBq81Fl1whTMgdciQuz6fuPjlh0fgIbbiGhHjbdlMKQ8agKwsigbwoj6+Cf
         32zw==
X-Forwarded-Encrypted: i=1; AL+hErGx1YNXD+2OTOEy0nemkxowfnCMGiKnwxnQGpsSAba0BTNnRVVtjI9AH2eZjXw1dxcr5iHYe+UHpGtVzA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/FU3ei1ag7D5jya83BAU8beRZBhAczWzsNouuaaZFcB44d4xg4
	a0j3t1+Iz5DJzB+DFHk4Xz4LNWWVXPjcPPQFvV5qZop+xy/5i2LbZ8eH+JeWoLvMSz8=
X-Gm-Gg: AZFdTZdXBFkOPS9Xms6jfok5GpP8a950nyPf+E5bskzmHRtCkNiNUgbyb6Ep9RmcsL9
	Uc6JqLxCk2Bbx6oRNk8WHkj/0/I7PMUJsMDouoHmATflLDB6y+idIGxwtwJfE3u6ez84VwRH/lf
	3ldMF7r5qLRcU1z30pJ1s46aFx1zq+mQH5mplYXOC2eyhhd14Qe/VpL19txrNecHbDQXCqv8P3v
	Do0MbeaIjE201ct2ETu1byo1EuYk4IAnqjnbX5CHSB5frfpQuzyfsnSyaROHDSPSZVQFcwazNc3
	2DvNt527Rzw8ucZYjwlfkWGr3Mx054UT8R/7LS8WjeR1g/breDK1a+seGDdgaqLG59UQtxfMINs
	MoJtUYZ+ThCjYD0Kd7foIj1zGfV80bmtDDaRGFZRJr4GPKn3gy02/LCQs63bi2AWyk+tB6oIm1/
	lxX4DfpCPTYtIWC5mGxD/JY+q7z0YqjvpZTelyWPbKxNRQ+LMPHlUQ2qF74jKoMxh4dvmYNEnaE
	ongeX6RNwah+9W3AKd7aSuHtBFgMFfpbKaft36DW/ZcK54KW0b6+MoTCyBDUuqWuXBoBVJ9+hp3
	YhgKg2y62kc1FsGla6WLebUvfwgU7WHwXn6xo1OimEnXJsypcz+wvnxxZ/eaRJUIlHshvZ3auPL
	IRod0suFxuUHMkJLI
X-Received: by 2002:a05:600c:8b48:b0:4a2:a3b:7aa8 with SMTP id 5b1f17b1804b1-4bbeb6eefb8mr31491795e9.3.1796381284449;
        Fri, 04 Dec 2026 02:48:04 -0800 (PST)
Received: from localhost (p200300f65f125a08416a865ccfdfa883.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:416a:865c:cfdf:a883])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bbea09a089sm85511775e9.1.2026.12.04.02.48.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:48:04 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Danilo Krummrich <dakr@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Srinivas Kandagatla <srini@kernel.org>
Cc: linux-arm-msm@vger.kernel.org,
	linux-sound@vger.kernel.org
Subject: [PATCH v3 10/11] slimbus: qcom-ngd-ctrl: Allow untainted use of driver_override
Date: Fri,  4 Dec 2026 11:47:28 +0100
Message-ID:  <6a8cc72276b88eaeb26e6c97d415747cec15d3aa.1796376468.git.u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796376468.git.u.kleine-koenig@baylibre.com>
References: <cover.1796376468.git.u.kleine-koenig@baylibre.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Developer-Signature: v=1; a=openpgp-sha256; l=762; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=bUKKKET8iAB+9wiswgonDfazZiU/k3oNZbUZDKVaJA0=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrEppOC0M2raAPRsS71IrOC/XLHh/XgZuSjGnRJ b40NPaF/Y+JATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCaxKaTgAKCRCPgPtYfRL+ TgdFB/4tPuPj7xQPobWmKxrpnIXkO9cxIaGun/TzeFml4cy+8+s+mWfobSGo7KRvzZgBXVe12gj ymJR1qU3FFIhBSDTYDN4Z+9FwoV37EqXmUWTI4z8fjmHG3YCIbTt+EWxzXyHdx8HFxdf6u58d3h gxsfYXWIp0TDGL/q5AD9TlFqF/62a+keNFvP4b7DYigm9buCeJwSzOy3zGhefmwd3INndubN+v3 rdJd/bOwnObZ0q6UD/+8iwttbqPP5RC5hEpUSrbmGte9B9gkA1eRjW85djeFeTTbHjMFPLwmlsS QiUegYb2zfMpwYB3n0ndRRQAc1v4dqfCFoj/NzwWQ+60lk/Q
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

The driver is expected to be bound to devices using a driver
override---see the respective use of device_set_driver_override()---and
so should be allowed to match via that mechanism.

Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/slimbus/qcom-ngd-ctrl.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/slimbus/qcom-ngd-ctrl.c b/drivers/slimbus/qcom-ngd-ctrl.c
index a29e57303046..5ac4dee87f6f 100644
--- a/drivers/slimbus/qcom-ngd-ctrl.c
+++ b/drivers/slimbus/qcom-ngd-ctrl.c
@@ -1849,6 +1849,7 @@ static struct platform_driver qcom_slim_ngd_driver = {
 	.driver	= {
 		.name = QCOM_SLIM_NGD_DRV_NAME,
 		.pm = &qcom_slim_ngd_dev_pm_ops,
+		.support_driver_override = true,
 	},
 };
 
-- 
2.47.3

