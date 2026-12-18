Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797568422;
	b=KWGDEFL8TdkEuBKR+J7iD2cRNr6XuLZkVYffR3JDyF7VmrDBdV3YJTfnE/t5mO2Gm3By
	 Qw24+PNC4tiR/O7wm59WEVrD0xWj+/HLd7f+9K7nQ2nLAsnslbvrFJ5AZPEc85Rk7OjsU
	 FOd11pIpxDefhu8h6xvxG4xVp8YYjDs7hGxyV4MGtX8TCUgoDpZx/A9u8BA01sG4ktE2p
	 f458a58LRyUYZHsmpSRR3jgvV1iBu7A4Bv2rQ0ohA12qWV1YnWLRHIIn0mJHKoqIyHDyW
	 H0BFPxwu9KeIMKL4en2LmL1mofGZ9UK4ab+7WCugZ3KmsmPg1ZloLODpNezWqB2H0PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797568422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hkb/pynq8HowoMdtwNEY5tFPqV9zkO/knc20oDOXrSw=;
	b=kxCi9pRDIUJk+ISwDsjOe6sFItn45hc57uvIbFGPOsRaYQ5NS65xh+rz6zlksqU4CcaZ
	 DUGnGXFWgNQiccciglnKqGX43u2hThtTzpeG0+GjFkHb1l2F0f8/ztRMCN4pK7zWv7sY4
	 oQ3bGF4P/d5dVs9o/GlmSznMta6Q+Xpw4a970rQRnKMYJCKp5ysnRhgMehlLfNGfIvdZc
	 7Jg96dRWMeco7ffrO3WpNKoz+qIXAdtsRFupUoRoll7jpQVSoD3sGi86cx/fRYlzGdNdK
	 1l7p9qz2WdMrXj+quBKwmQUgs75BLBjkRPCL2LW0Wys6rJQWvElTivm/FGyZjtr9tVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bRKB4E0q;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 303A6606A32C
	for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 04:33:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 303A6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bRKB4E0q
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd86ee2b3cso11108965e9.1
        for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 20:33:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797568420; x=1798173220; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hkb/pynq8HowoMdtwNEY5tFPqV9zkO/knc20oDOXrSw=;
        b=bRKB4E0qe/nGBrLMx61l5VXMailtAUJCiRin1RsA+Vn5yckBPdDowMdcpuAgN43nSF
         0WrDzXOjdwj057BrGOdZCsC7Yf7sURQHvueMVov9ea83+pCirmjD8vYR6CMUMOilW9lM
         bs38Ev37gUafse4LLOEpDbJ+FlR8FtoOyVgzIkt1j+UdKpWuGVbzL4dW9BX47/YIpsrm
         wTRBZLs4OgdE1hEel/kNrFkyldZ2CsNBdy0K0NCwSoDaIQ4TDZT7z9Ywa+kNR0FZK+eH
         v6ZmKAc+/me6HXXTvQH+uTx0WX51fXPCboQKiy1f3NceXXWqv2mLGaKqHbREMEbtdpH0
         7QjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797568420; x=1798173220;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hkb/pynq8HowoMdtwNEY5tFPqV9zkO/knc20oDOXrSw=;
        b=iZVijY9N+fv2YDRK/voMfpTwzgLXE+dG64+u8KaON6kkT+8vNqDXj6g3kR3FkjN0Cf
         bRyeXkBELRa0uanE667uWnH3lo7NWo/TdK+GZOKpT66e6NHcvYBHFzskIBC66RYi7q4A
         0o3oVxMhwgb9IW4Cse/sCPl8J42zp01v9k9ZZVSVwocbGfQXSLOrzEQHq+jBnLrwJ4P6
         mnLxPYetGrHENTfTRgbPb9J7eaeujfhSS9/RzV3eFsIp2EVt6yUuDIuEZJ1gLxlIzS9q
         ekUWTpTHyVnrGjyC890QVgK047qRvfH4l3yKdtBhayYm00YObRm5KNjL+yjUXXvSoG5R
         wacw==
X-Forwarded-Encrypted: i=1; AL+hErExzpB2bLoZ57f3uaNVALXtRAR3N03Nn/daKP4PHt0ptW0IavPx+SsD0Z9Dhcd88x8oBtFtBndMdcoBmQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uES0x6mSc50heMVtIgVYkJEyQzdAwNPz14R8sLG+CVQoOmqIyzE
	329a9k8QXr1EPOfWCmaK2XNg/8pfXaDRLqYYJiWpT2DJO8JGW5CR85oL
X-Gm-Gg: AZFdTZfYWVeLqo1wILCAm1byPqpg9W3QaKIdOSfwFHQA/gQyPKxSL3g36EHeQBbM05m
	G9Tho6KDVQnRkOhxs3dkFQSfdgmw3+Hz8u2Ccf7x7YjPPgB6CZsbDFBtB82s/Fg3ELMHBbiZu3g
	WRPQt5i2/JidfXN/9LA2Yp+GtMzYkCAzDfCHmpIKP1Jx2WKYKpmKsMspOxXRXmSVOf4cXazs05e
	BIz9ql443TK+3ej6xC+numVZeArU/UtzjnIMXid+HvHsF1s34OaKTBKZj+rIvUAFnMtLWBNqEat
	l7dTVc6bnPjHw6oUB2TPOImQ0s0soxOFA0muY5OdsJpr/AYtM4JvmO0asrLE89OUfSlNqUC8szS
	RORU7/d3ae/TPMeBdbvW/ugV7cy1KuyxmjI2kzQ5E28Q8V0Mi82iKba7aelnxDyHPV8aacKTGkO
	+FCM6GfIr9QtxUZ8AtImRIFU3dS/1glBUqIh5oixvT88bZ8bLFgYAzfURfwCnF4ennNFMa0w4d2
	hxW6fZSKmgXN/c1I8s9iOTaJF3TEZHD249rnUjEMmupmrhqiFKUhupP/P5rAWISdOvl0b23wVa8
	SfTk8q+VlvYLV8cODDtPZ2Jt1PLuDrTPep43qBL/tu1LC6QhCMv2RPn37CDx6dLs2nDaulK5mU9
	fJwliz1Ee7L4KJWGwsFhEL2MBylsuxGcs3b8z5JX6KpO8soW+P8mrDPOU9bZDqpyoIfCq44g5eW
	P9DocJPE1iiPH0yCelqUlUN4F6wY19ROB9Wh0oHH7OZt3OS8+l+ZM/IJn9Vgvsvhi6alJsQvs1G
	/Eb+6VP9bD4j3QB58FBlkzz54WG7lE=
X-Received: by 2002:a05:600c:34d5:b0:4bd:803c:837 with SMTP id 5b1f17b1804b1-4bd9e0fde4emr67903575e9.17.1797568419475;
        Thu, 17 Dec 2026 20:33:39 -0800 (PST)
Received: from fedora.tail7e968b.ts.net (host-79-0-11-79.business.telecomitalia.it. [79.0.11.79])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7fdsm16920381f8f.30.2026.12.17.20.33.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:33:39 -0800 (PST)
From: Luis Di Vittorio <divittorioluis@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	linux-sound@vger.kernel.org,
	Bruce zhao <zhaolei@awinic.com>,
	Weidong Wang <wangweidong.a@awinic.com>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ASoC: aw88395: Fix firmware bin header array overflow
Date: Fri, 18 Dec 2026 05:33:38 +0100
Message-ID: <20261218043338.53554-1-divittorioluis@gmail.com>
X-Mailer: git-send-email 2.56.1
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

aw_get_multi_bin_header() reads the firmware-controlled bin_num from the
ACF blob and appends bin_num child headers to bin->header_info[].  The
multi-bin header itself also consumes one slot via
aw_get_single_bin_header(), so a multi-bin header needs 1 + bin_num free
slots out of BIN_NUM_MAX (100).  A top-level bin_num of 100 therefore
writes header_info[100] out of bounds, and a nested multi-bin header can
exhaust slots already used by an outer header.

Reject a multi-bin header when 1 + bin_num would exceed the remaining
slots, and check the slot count before processing each child header.

The out-of-bounds write was reproduced with a QEMU kernel harness using a
crafted ACF blob (trimmed log):

  UBSAN: array-index-out-of-bounds in aw88395_lib.c:182:19
  index 100 is out of range for type 'bin_header_info [100]'

Fixes: 4345865b003b ("ASoC: codecs: ACF bin parsing and check library file for aw88395")
Cc: stable@vger.kernel.org
Cc: Weidong Wang <wangweidong.a@awinic.com>
Cc: Bruce zhao <zhaolei@awinic.com>
Cc: linux-kernel@vger.kernel.org
Signed-off-by: Luis Di Vittorio <divittorioluis@gmail.com>
---
Testing notes (not part of the commit message):
- Reproduced on a QEMU x86_64 7.3.9 kernel with an out-of-tree diagnostic
  module calling aw88395_dev_cfg_load() on crafted ACF blobs; no physical
  aw88395 hardware was available.
- Repro sources are in repro/ and raw QEMU logs are in logs/.
 sound/soc/codecs/aw88395/aw88395_lib.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/sound/soc/codecs/aw88395/aw88395_lib.c b/sound/soc/codecs/aw88395/aw88395_lib.c
index 7d0cbd3..cdaf0cd 100644
--- a/sound/soc/codecs/aw88395/aw88395_lib.c
+++ b/sound/soc/codecs/aw88395/aw88395_lib.c
@@ -163,6 +163,11 @@ static int aw_parse_one_of_multi_bins(struct aw_device *aw_dev, unsigned int bin
 	unsigned int bin_start_addr;
 	unsigned int valid_data_len;
 
+	if (bin->all_bin_parse_num >= BIN_NUM_MAX) {
+		dev_err(aw_dev->dev, "too many bin headers\n");
+		return -EINVAL;
+	}
+
 	if (bin->info.len < sizeof(struct bin_header_info)) {
 		dev_err(aw_dev->dev, "bin_header_info size[%d] overflow file size[%d]\n",
 				(int)sizeof(struct bin_header_info), bin->info.len);
@@ -193,6 +198,11 @@ static int aw_get_multi_bin_header(struct aw_device *aw_dev, struct aw_bin *bin)
 	int ret;
 
 	bin_num = le32_to_cpup((void *)(bin->p_addr + VALID_DATA_ADDR_OFFSET));
+	if (bin->all_bin_parse_num >= BIN_NUM_MAX ||
+	    bin_num >= BIN_NUM_MAX - bin->all_bin_parse_num) {
+		dev_err(aw_dev->dev, "invalid bin_num %u\n", bin_num);
+		return -EINVAL;
+	}
 	if (bin->multi_bin_parse_num == 1)
 		bin->header_info[bin->all_bin_parse_num].valid_data_addr =
 							VALID_DATA_ADDR_OFFSET;
-- 
2.56.1

