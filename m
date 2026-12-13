Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797201991;
	b=b+Tr+/cgctQySRhGXXfVbnPjLKZujqmvsxnTwqAKfBYMubqXF2G7eg7sKAjZNfEsnblx
	 XBbNuCOs9a63sanDx8d5T0AvwW5+VAkN/0meWYbjxMXOikkNW/XMvpzXlHN52CLpjhmsS
	 9ngO7x9MoqlyB0AIaaf3FwB86nA/OUvzLKgNgeXLdV03FTvoRnR1pR8uE5b01TRwQLK+J
	 N57dtUQ3EH0WZNd5c1AeyXEFCOBRTPaPayybxbvYAfGX4rAgTNUQWkQpSbQw4Jwr+ypxc
	 8PuA958+atwYqNEp269EKXuL3T+QvgQ9R4NBatfMfwoAusuuvm5mUXn6vwhdlt9J5TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797201991;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=jn/9EDxS6cSjiDSsVEn25L6rdKs0whSUpaiPGvcmeG8=;
	b=cK16B+2ZtBzdsh3N0f05KP66QsVfFgg0sUdZWeetxvexfPel5lS8UOztSsMAppkgCQ08
	 UzDEprl6hF3q1Okot3FGmdQAKDNtRv7GGqBBkh6bjNWk58e06AiNBQ8cwiqAXHWRmPd2S
	 /EdXhQERDKMOd2e44JayGlp7RbrV5mMaXElMK7Z2AZ9zUlc5lzHlZk2PRgwDRi/742MgP
	 hiteCS1sGWq4nhlBwKXg9FQn0zlhhlpoGoCDonKflWuvONH8JT2Tedfq9/g4NV74yr8gK
	 fTSQx85FoxUrmvmiWVnndREZXYUjzbCft5ub1mS1B0TzQifgRUPJSZ9pY+zWR+OQHrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fAzIldD1;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AD25606A327;
	Sun, 13 Dec 2026 22:46:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AD25606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fAzIldD1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=jn
	/9EDxS6cSjiDSsVEn25L6rdKs0whSUpaiPGvcmeG8=; b=fAzIldD1hN/BwZgRO7
	FM3guNKsLd6bWRARYy4TUFhsqvlcoxB15X98F+gBxY7ANuEi6YoVMa6HBpLhJqJz
	UkLnsjKRR9/Pv7G6iYtQLjUECqAA4K+eK+V3PicciTm0XWgZBe/f7QBwBcsxaWR5
	Vw3I1kgwkIbSMyDzrpn5sMI74=
Received: from localhost (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3H1gsIB9rK57WPQ--.31484S2;
	Mon, 14 Dec 2026 06:46:05 +0800 (CST)
From: Yong Zhang <zy349931@163.com>
To: andersson@kernel.org,
	broonie@kernel.org,
	srini@kernel.org
Cc: lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-arm-msm@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yong Zhang <zy349931@163.com>
Subject: [PATCH v4 0/2] soc: qcom: apr: let drivers install their callback when ready
Date: Mon, 14 Dec 2026 06:46:01 +0800
Message-ID: <20261213224603.25387-1-zy349931@163.com>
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
X-CM-TRANSID:_____wD3H1gsIB9rK57WPQ--.31484S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrtrW8AF43CryDtw48Zw1rtFb_yoWDWwc_ur
	9ay3s7Xw4UWFW7JFyxGr48ArW7GayUWr1kJa10qr9Fya48Zr1UXF1jvF1kKF13Wr4DJr17
	JryUXFy8C3WxWjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRMtxh3UUUUU==
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6g21umsfIC0w+gAA3b

The APR bus installs a driver's service callback only after its probe
returns, so a reply to a command sent from probe is dropped.  q6apm sends
APM_CMD_GET_SPF_STATE from apm_probe() and waits five seconds for the
reply on every boot.

Patch 1 adds gpr_set_callback(), which publishes the callback with release
semantics, pairs it with an acquire load in the receive path, and cleans
up on probe failure.  Patch 2 makes q6apm install its callback once its
driver data is in place, before sending the query.

Tested on the Xiaomi Pad 6S Pro (sm8550): the query is answered while the
driver is probing and the boot no longer waits for the timeout.

Yong Zhang (2):
  soc: qcom: apr: add a helper to publish the service callback
  ASoC: qcom: q6apm: install the callback once the driver data is ready

 drivers/soc/qcom/apr.c       | 24 ++++++++++++++++++++----
 include/linux/soc/qcom/apr.h | 14 ++++++++++++++
 sound/soc/qcom/qdsp6/q6apm.c | 10 ++++++++++
 3 files changed, 44 insertions(+), 4 deletions(-)

-- 
2.56.1

