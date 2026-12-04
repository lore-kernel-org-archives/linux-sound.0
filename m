Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384519;
	b=AlsThNIX4mL//oN7V+IJ4aSNKXXJi1yFRWYS7A/iGVQvzWcX0vAeEcLUp3AFW2GuYnRo
	 DpUXP6lKQOfuW5RRn2gPETPYeLZh+pARGKGqCILC09VCi29LjIEfjG9Ewx/zob91SsKGI
	 MEVOX8QCRv+wW4krfzA4GSJoTq6SGPtZ7gGSfIKO8RC4fMar4d1PLeJazwARUqXcbnfPM
	 3prhHD5dhp+OLm+Xb5BT8DctEOY4iwUbq8LomjLbqOjLi9VHTXumHcY/UIleA8RhtjCLR
	 kHyhKGiTrL148rpmzSCP6EiriCAW/Igd7pR24f6LdBcXuZANqHLGTR4xN2Zxz5H+NKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZWS/URKDi3CxzRzIYD07XFQfgBg5+XqqUC8GcndTTOo=;
	b=0aC1dQrIeGguwJzVLRrfhodwaszfWwFOBL8xEjlj40CRNRGS2gY63RPx1MDqxoPw3HVx
	 Oj6r/GSWUEGY+mbKbWLC4KvC342V6w7oDVkP8ezTvQysnWof10Z19c0giHLM/Pg76nZbc
	 6ngjuvT2rwU9LVt0mpsrhSC91bvdOhgzSLL7WW0HWnxpj75vbXrOKwTPEwGM7KzNLmbqk
	 Ok8vz6pGMQA7VDL7HjnJSypxlQZeE4VMkalmCcGXxgAcIOGrWoaoKsF1FOUAvDLzKeAA7
	 w+r/6ohuti2wbQZzZ8UzUgf8ZOL1F2E2biiHhAPTTreEtO6sCXNMR/c5rTInqoJEUUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VNhFVOkJ;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 534C0606A33C
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 11:41:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 534C0606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VNhFVOkJ
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386bd881d39so1506024eec.1
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 03:41:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796384518; x=1796989318; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZWS/URKDi3CxzRzIYD07XFQfgBg5+XqqUC8GcndTTOo=;
        b=VNhFVOkJHbdIG8F7JqV0udSgUPQyLk8LiFWM4kZzPBelj7h3e/lHRdHPosgxNXPwQ5
         Q7ZZ23r5g3+BQtvob7Xr62qvZxYjuACZJYZF5wge5RtwYYjkmB3Y9fbAsOXxSeN9I7o3
         lBfU2msJMgnqYMA3LL5p+PzLcM/HqlhhgJA99lUXGfu6ovAwJ6ldpCS/vAb13p6gqNuo
         XbAXA6AJ99C5vwhgkQIbk8FxbUESt6OwBDBMmnmnMi0FwKGHXlsDbBlCeO1f0reBzt5u
         Ne5on7otcrI3hdLA1ih48ZlEqGYbrqckP18fzJuejqk5iRSMX7+slUArdUyE0KzIEeEV
         Bv8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796384518; x=1796989318;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZWS/URKDi3CxzRzIYD07XFQfgBg5+XqqUC8GcndTTOo=;
        b=fThGIEdKPQ5Sd/r4+h5Z9sNA54Lqjmc622AAGx8CPLSR8XauyZwp82qblxBu50Cezb
         f0QWopqa3d9vF9Fgr1C04G9SyFJw5eXsN6a4FUcTIjehjOBAYn+vCJBtCVMgSm5Pmnld
         qFISOcXb2mUaey+HvKy7pBduU9yPOqHrv7w2uMP6+E6cAp9w288BMBSlMzRhDHWPvmme
         aNnsOD4RBggqn8IsOfxFnTpwm9BBc+PsO6NSRTgiFvbGE9j9pgAwu19mMA4WWsugFPBa
         HoCrf7qaGeovkQkICn+ZLPvrWryH9VJexvXCkFRgnTI/H0pioLVjr7d9S7ByIEVpooLk
         NVHA==
X-Forwarded-Encrypted: i=1; AL+hErEYYtO8AXfLUNqgf5b+0/7+iDpDHujxSQh7cOm4+lQw2NKIUyWbA8QAikOWpahxYDbEitby95XMCorpcA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8AcOu7FTrRgqGT7W64VKnYUHBK4EXzum22UF3GQ0VXDQuIcsxV
	fpdlJbIiF7W2lVQ2JhSnXDJcLthBBAOPRH+B8ilScJOuO2yYphIMO909
X-Gm-Gg: AZFdTZfe7Z24wzbz67f4Bvff0531y4vAJx+oL/P6Ktgut4/ZBA6ZwMBXwv/VWREKFVa
	yGBlvY9ncpDZm/yQEJlCxcbUm10pXxsBYGC+gStgux6WOnRZaXQzXPpJRAKVA4zvkVOBEJRE+bZ
	W2GbI+5ESyktPeuiuFpwHPrBf92S3pdrIxrIddQNl0Erxjo1U3g/gl8AqUD8W0NS8R58bu10D1J
	uBXbvBl5i4TFH3LI3PWbs2uL2Zbyk0hzklmlFcOKshc8WMh+YGfVx81PVtP9y8izriVXY1zZkTu
	531HIYYzO91O5zq3sHWuL2WNgL2nVeGhlwnNaMvMLodlllF545+BkWHkXnarVznux3UVVv2DPU5
	HElX341yU2QTt0GdDF5VpR0/kjEXtRhQqWFdR1MT47kZuvancUxJy2+0YUPFSPGkf2AKvjj6G3j
	alyHPtPCehKTLN4iqe4YnLRa4ZddlMdudYOeWnrD15YbWv3nZ6Lch1tCi2rDzqAeBJFb7sjrK1O
	hw9aij/M8lJTL0fxXTpb4KN+rZ7XbizG7YlGYaMDhPoYNZ7xuSlpL3k1IEAU9K/fhPrVWmt1MOy
	zAb6kTEUZjTyJJaQQKUnb8Pn4kv5rGqo+c+Q/bS3Ofvfzp8seA28
X-Received: by 2002:a05:693c:63cf:b0:387:4332:d3d1 with SMTP id 5a478bee46e88-387521a1addmr1783881eec.41.1796384518147;
        Fri, 04 Dec 2026 03:41:58 -0800 (PST)
Received: from localhost.localdomain ([103.149.158.169])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c61esm8143692eec.4.2026.12.04.03.41.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:41:57 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: perex@perex.cz,
	tiwai@suse.de
Cc: linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>
Subject: [PATCH] sound: Add a generic result header
Date: Fri,  4 Dec 2026 11:41:22 +0000
Message-ID: <20261204114122.4465-1-sreekuttan2156239@gmail.com>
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

Add include/sound/snd_result.h to provide a common result
structure for sound APIs.

Some sound APIs return unsigned int values but also use
negative error codes to report failures. Since the return
type is unsigned int, negative error codes are converted
to unsigned values. This makes it hard to tell whether
the returned value is an error or a valid result.

For example, returning -1 from an unsigned int function
produces 0xffffffff, which could also be a valid value
returned by the function. This makes it difficult to
handle errors when the full range of unsigned values
can be used.

The new result structure uses a type field to identify
what kind of value is stored. It supports error codes,
signed integers, unsigned integers and pointers. Helper
functions are provided to create each type of result.

This allows sound APIs to return errors and different
kinds of values without using special values to indicate
errors.

More result types and their corresponding helper
functions can be added later as needed by other
sound APIs.

Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
---
 include/sound/snd_result.h | 61 ++++++++++++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 include/sound/snd_result.h

diff --git a/include/sound/snd_result.h b/include/sound/snd_result.h
new file mode 100644
index 000000000000..61503675e7fb
--- /dev/null
+++ b/include/sound/snd_result.h
@@ -0,0 +1,61 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Generic result type and helpers for sound APIs
+ * that need to return an error code or a value of
+ * a different type.
+ *
+ */
+
+#ifndef __SOUND_RESULT_H
+#define __SOUND_RESULT_H
+
+enum snd_result_type {
+	SND_RESULT_ERR,
+	SND_RESULT_INT,
+	SND_RESULT_UINT,
+	SND_RESULT_PTR,
+};
+
+struct snd_result {
+	enum snd_result_type type;
+	union {
+		int err;
+		int i;
+		unsigned int u;
+		void *ptr;
+	};
+};
+
+static inline struct snd_result snd_result_err(int err)
+{
+	return (struct snd_result) {
+		.type = SND_RESULT_ERR,
+		.err = err,
+	};
+}
+
+static inline struct snd_result snd_result_int(int value)
+{
+	return (struct snd_result) {
+		.type = SND_RESULT_INT,
+		.i = value,
+	};
+}
+
+static inline struct snd_result snd_result_uint(unsigned int value)
+{
+	return (struct snd_result) {
+		.type = SND_RESULT_UINT,
+		.u = value,
+	};
+}
+
+static inline struct snd_result snd_result_ptr(void *value)
+{
+	return (struct snd_result) {
+		.type = SND_RESULT_PTR,
+		.ptr = value,
+	};
+}
+
+#endif
-- 
2.55.0

