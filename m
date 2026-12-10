Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919431;
	b=hO6sEHiYCbCIrb8kHNojJ3qaauly0uFJw589W8hl9ZxMywf6lg3ENP+fr7JKVfGUbMJR
	 KTOdNO49V7avGd283/p+13DeeEW2U+8Eol9fLOut1MR7DQWV4flUgfZ+FME6IkoJdxnER
	 FvbNPvkRULlYQA6alSjl0v1PjbAiIFNYiMyveT7jNxL1+j2c9AibDJVoKBu+iN0cylqZR
	 MbKxkMQURgNqBTJU6CcHN5mgFtusKJ+hesVtJcyHv/qU5zBz82sIH+4nlOa6zfjjkU3qU
	 psaMvU9RmxGLl297lycVGgAxCan9D06Ak5bEdxWT6s31bwomg0i6YhmEWQtVswTZg8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rrN8wj+2pQtG1DX7ETXgBm23EQfzqZ3DqZVsNZPXv+s=;
	b=zCjJq1BFpZ9hFC2dKpeqUqE2H/cXz6c3OIj5cZHh/oSnSIh5UAt5uEJS9PqnX7utcM/1
	 7VYkT2fzw4h3qXZ7FMcRAVWzOgXvc76NXhrPvcMNvHmi4lFKJv7uqnSuIAcP9pzZlwmkf
	 EB53r8oC6Ex2CS89+bnvB5VDqKuSO9XChWWL2csRPrJv8C21m+qDacOOVWe1ZZsi32vXQ
	 /NBcUTRpqytwmxldhF3X680TdwTN3gtdn6tvpG7zhHLxHK/troYeFP/gLOvFQxp3F0nsq
	 Mp2uFWlbfifgt5Y2ezG6A38/GlELYAHiKUQsM4QYAgzkMpE49ZdXL9/Xjzuo6dkZmgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arduino.cc;
	spf=pass smtp.mailfrom=arduino.cc;
	dkim=pass header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b="Pi0Bj7/R";
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F5A8606A32D
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 16:17:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F5A8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arduino.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arduino.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=Pi0Bj7/R
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a9be758734so1929479f8f.1
        for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 08:17:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=arduino.cc; s=google; t=1796919430; x=1797524230; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rrN8wj+2pQtG1DX7ETXgBm23EQfzqZ3DqZVsNZPXv+s=;
        b=Pi0Bj7/RhAlO3m+SVvvt0POMcfMCDVt5OrTDtchZ0ZlE7GHw/VF9ekfcGKy+bE05zM
         Sg9A7XHDk/2BHtQ7Q3HqTyPn3WZvi4+ZMZnCeGdWQ0/sb3Mk+Wux6fotFnO18QykgSFM
         xrlgtGqLYVm0SwpzToaViedSg9G6Pcu/yFgdg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919430; x=1797524230;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rrN8wj+2pQtG1DX7ETXgBm23EQfzqZ3DqZVsNZPXv+s=;
        b=JbGR15hzgInuiPgnehb/vPOEyH3oDByBHGb8VnOWtN7InkK9H2Ajl3FrHn3qv9qfZT
         d3WwHCgZ0kQYmVfsyFlpHnGCZIcAJaT0Q9UL8eRMfPCcRD+6k09paJKJeWk6E2LnM96P
         YWSxpt4ChXkeokY66gi8FK3Ft468eMLKLJOp3LQkQ6uGcLMjGwqSC5uoZpGJEbZZcZTv
         N99tTdNR3w/E9iprmKPKWZOCSSXT1auFTeiWjuZWm0bKTCQcMJskp37Xed+c+8IgW3B3
         9/uP94MwQyDW8LCDvTswDps/arRANCEBb1MkyKg3xXXJGG7Bf0ZyIWn1JY+UT28DB2gB
         Q9AQ==
X-Forwarded-Encrypted: i=1; AL+hErG/43btmyFjJ6tPHSjvH9kdh3z72JkX/O6l91kDZUnOFBGZ3EjAChyDdU0cZ8eJXlWwu1nPm7OcgOtAuQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHRRDzvU6r9+ZRKUXmFYeMYu9qK6K4ikkAusavJwR0kJpl5tiOJ
	yOIWt3dKjeHzWofs5o3/pPz9j2Ty4yfgROBycFM5VoCMy0/0yf37UI6iipPMk5tzl/Y=
X-Gm-Gg: AZFdTZeTD8GvFhg57AbBf85Yunowo8EWgRSUP28QzeH4q3lmgJm3TmeddBu6J61BLMo
	Wm+4fBjQY0nJSKt7d/89JZqKjzTyCa50IZ2978N0brdw9UMSiDwDP+KfqvCdcC+aOQIyi2tsRi6
	1en/N46bNFGl8LPmd7Dmw81NP7Av9lWQOZWO3XzYf08GEd7/iFrtC1oR7SXW6pqLrdY/ly1ilYw
	QrUx6HtmsS/MFb/zRLWizaO2ooDj68FgYl/Oh4hUKTsp5osw3fVXzPpkugfKKkdj2aCxrfeCa35
	cmFNDuYwEw5LiHrBSOGEv+JBzzpqw3i2H1qyg0NNIK0PitgXxhab3eVapBzimOFx6ZdcaU3cNCH
	OozOdZzK8K2mTAIKQMI2a8q+l7MXLZsSKffoinnPN69HNN9ppRN2RI01dYdeOahpZmnDLXB/n/L
	PMigl5Rk1qca8+1enINsw5JFxKANq3egClNq9lfIRg/4UwhQdkLXvpNMI8kmMUvjaegcnQ3CbhC
	UfBnj6luKxTy+UGxKFJaV5KlcAkz/QyGK4WYw4GnUeqrL1iJCCFQtEFaPlh/LJYve+bmeDnzXfu
	f+AqCFKZ5sdGas1hrLQscZB98neW3FElhfC++XvBibQeDfNObvA1FEHBb/mFWw==
X-Received: by 2002:a05:6000:1848:b0:48f:d7cd:a5ac with SMTP id ffacd0b85a97d-4e03b2afd2amr13352013f8f.0.1796919429810;
        Thu, 10 Dec 2026 08:17:09 -0800 (PST)
Received: from riccardo-work (public.toolboxoffice.it. [213.215.163.27])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a338ef7sm14956785f8f.57.2026.12.10.08.17.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:17:09 -0800 (PST)
From: Riccardo Mereu <r.mereu.kernel@arduino.cc>
To: Srinivas Kandagatla <srini@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>
Cc: Riccardo Mereu <r.mereu@arduino.cc>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH] soc: qcom: apr: zero-initialize the response for packets without payload
Date: Thu, 10 Dec 2026 17:17:06 +0100
Message-ID: <20261210161708.642444-1-r.mereu.kernel@arduino.cc>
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

From: Riccardo Mereu <r.mereu@arduino.cc>

Since packets that are exactly as large as their header are accepted,
apr_do_rx_callback() and gpr_do_rx_callback() pass such packets to the
service callback with resp.payload never assigned: it is only set when
there is a payload. resp is on the stack, so the callback gets an
uninitialized pointer.

Zero-initialize resp, so the callbacks get a NULL payload for these
packets.

Fixes: 4fca1bf7c924 ("soc: qcom: apr: accept packets without payload")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-243398@kernel.org/
Signed-off-by: Riccardo Mereu <r.mereu@arduino.cc>
---
Sashiko pointed this out on v1 of "soc: qcom: apr: accept packets
without payload", but v1 was applied (4fca1bf7c924 in drivers-for-7.5)
before I sent a v2, so this is a follow-up on top of it.

 drivers/soc/qcom/apr.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/soc/qcom/apr.c b/drivers/soc/qcom/apr.c
index aba7321c61b6..81328ca0d42c 100644
--- a/drivers/soc/qcom/apr.c
+++ b/drivers/soc/qcom/apr.c
@@ -200,7 +200,7 @@ static int apr_do_rx_callback(struct packet_router *apr, struct apr_rx_buf *abuf
 	struct pkt_router_svc *svc;
 	struct apr_device *adev;
 	struct apr_driver *adrv = NULL;
-	struct apr_resp_pkt resp;
+	struct apr_resp_pkt resp = {};
 	struct apr_hdr *hdr;
 	unsigned long flags;
 	void *buf = abuf->buf;
@@ -271,7 +271,7 @@ static int gpr_do_rx_callback(struct packet_router *gpr, struct apr_rx_buf *abuf
 {
 	uint16_t hdr_size, ver;
 	struct pkt_router_svc *svc = NULL;
-	struct gpr_resp_pkt resp;
+	struct gpr_resp_pkt resp = {};
 	struct gpr_hdr *hdr;
 	unsigned long flags;
 	void *buf = abuf->buf;

base-commit: 103bd40a947d14ecf43e248d5538829fbccf7fbc
prerequisite-patch-id: 0000000000000000000000000000000000000000
-- 
2.56.1

