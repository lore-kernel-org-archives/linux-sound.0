Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.59.177.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796177765;
	b=ahlQ8uIGseuu/0MduwVEQirjGdDfojOlO1M0Rwqg+nXEHdo/hNJ+2vI6G8TcHA3r3VQS
	 /pppBoVY3r3WKBbJZLUpAU/57f8fS6FqCNwb3kV5LiVM16NNl1DgAW/q4PuLskcxF1PLB
	 VN7kvkvBEIpDbmz3I1+inqVUTBRAAsLpXJmeFqFJ3iBhbY9BIdk7O3Bm5CdBVK2Evb++J
	 9qHTU4cSzzTRCNaJO2Z+yiPEROlxDBd+GBS8dI80aHTqlPP3zStc7fe8uPqB9V7JKOaZT
	 9bZ6uhdKOrQaEXqzep5d5EeSwHRYX5W9hrrnilhkjYE53NOLENB3beEB5At1BuKrsGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796177765;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=bLGNKsIFvqIv6euewSobd/1O9BflyhZpVovL+b6BlOk=;
	b=MxP7+Szhz6HguKx9RRGePJFko10bJ4IIdk47JEJL2Nq6qqaM6sQ+RIv6FzG25bSjXiZL
	 /VR4xOOh0OktCMBPHOkdB7DUwIC3pgRxXIkgInZ8Cs1zCOLuoC36T+WWFJjuRpWX7ABVu
	 D0ISuAIIIcKXoxpngvFwBOmMQr0hxPcG/HX+zI/1K4Z8nCiz7yIh+srf1iNGwrw0e1FMl
	 fC1SQ9cQpaXhHbdSy3Gh/f4k4GYacktghNWlytzlAXw5drdc7pTXpAnYRlL+u/m8XNvh5
	 HZKc5d7jyUNtuRE+y4TSEzA675QL021BKxt0uR0SVjr0wGiwTP9K9MRFEv+FpyZ2/sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniontech.com;
	spf=pass smtp.mailfrom=uniontech.com;
	dkim=pass header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=PoYILgFd;
	arc=none smtp.remote-ip=52.59.177.22
Received: from smtpbgeu1.qq.com (smtpbgeu1.qq.com [52.59.177.22])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDB41606A31A;
	Wed,  2 Dec 2026 02:16:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDB41606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniontech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniontech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=PoYILgFd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1796177728;
	bh=bLGNKsIFvqIv6euewSobd/1O9BflyhZpVovL+b6BlOk=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=PoYILgFd9TNle8RBU/umeDyrl/9czEoj+spj470vq7Ra7QDU1cidn2CaK5C0IAKVk
	 wRUXmv4b+5jjIgZQ2LhkrsvyIVK53KFEPex9ZasFbuM+FOeT7bDLRGrHT8gICmEbF7
	 5ptK1a73PdQqFvT52GKgASeCDCbPK1seivhG+Ha8=
X-QQ-mid: esmtpgz11t1796177714ta7361e61
X-QQ-Originating-IP: +1fPSc3roSXKtcPhkDOhMbUwK8Kqh0hAkDF6AIoWQYQ=
Received: from PEC004119 ( [113.57.152.160])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 02 Dec 2026 10:15:12 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 7117488987272035375
EX-QQ-RecipientCnt: 7
From: Haowen Tu <tuhaowen@uniontech.com>
To: broonie@kernel.org
Cc: lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Haowen Tu <tuhaowen@uniontech.com>
Subject: [PATCH] ASoC: max9867: Clear stale rate constraints when changing sysclk
Date: Wed,  2 Dec 2026 10:15:10 +0800
Message-ID: <045AECFC117AD938+20261202021510.2646207-1-tuhaowen@uniontech.com>
X-Mailer: git-send-email 2.50.1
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
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:uniontech.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: MQ+wLuVvI2LQth0qPp1GHR9H6Ur56WcbQk5km1DC81K4LaaKX6N2FGZD
	zwub1+TSrz9ncjjrBYJTBcWMVFTRNwHGrdSLAKY4rNl9IF31bkb6XvpHdc25q/CNKEl8laH
	u0oFWmSVY13EGVEHSOaZI/D7/dRfwfMF7KuGF0AbdDfARFd1RmdxJi5O9vdrtTwOQloMUex
	bjfvASi4r6nFuKCzWr/q7eBnUtxxaXnxoJRxlucloWYy36eNRKBcqk5+tVrFaCjgYWXMqVN
	OprHFg0HNeSTzVX8aiJVfACFIRDgTaDsseFm9Ar8Fp8WfLQZnlNnCah6uL0fObWJqb74YYn
	GxxLDVFJ645Im0tgjinwthEB9sv4acWhwIMQpX7KAEl2ernxdOU8hlquYq/j1JGJl1HewJO
	6tHnt5TIMnOUiu/X9GTRaED3/W4oNal5yj97SmsksnRsvVZTNNRJE8QxDU1OgAA0HaMZ/Wr
	f5uE7pCATcnvVN/6eGj5TjIrdy+dRhKo3mbrobHzFJAY6AONBBzhSPWGnIGvjqNEXDlduyN
	dbmwecsi1nqRHHk6nke3sBpBVVQsVoXii6ekyce5UNamtULx/D8yHNAbdmE8WcGbDHaDrXk
	rN9gIiFROqmiP+gwrK8RocRLZ7NRWUFKxP0+3SPJLnie8GaU7JT8BozhQUYYYSbE+8Jtqph
	MGvr5mA9x8THtOuwt2OjIxAIvqLJtIiaj5A4CrikM00DgGb5VZBH1kjyukZMMhQGnPOf2S0
	jDEe5F1K6jlFwnzgqobOEpwMz8c13Z5NxxdvBD6gaBUBIxn9QUpIWgAxnuwVQwXjz6T1Vv/
	JkXcDsLPQbLyZsh349FyuSZGqstVolUFeVSNxqdHds11iN1PXS54vUJjkzaojFivPPjhriV
	sIdl+jp+8Z6M1VbXRTfu9LRKC4rf+wlbabbTmGYcwubENC2EKkV/IofvgwMbqdNgRiruB1g
	GBNSNwKsVuOy9ju3IPdKeasEBySgVTZfgg8BLE7WXhEZ/O4OKwwM4zaLyoY5mq6C6tae+MF
	MO+ywFXk4uSRd77VJjwH/CwAQKul/s2tdt88VMXA==
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
X-QQ-RECHKSPAM: 0

max9867_set_dai_sysclk() selects a rate constraint list for clocks that
are multiples of 44.1 kHz or 48 kHz, but leaves the previous list in place
when a subsequent valid clock belongs to neither family.

For example, changing sysclk from 11.2896 MHz to 13 MHz leaves the
44.1 kHz list installed. max9867_startup() then applies that stale list
to the next stream, excluding rates such as 8 kHz that would not be
restricted when starting with a 13 MHz clock.

Clear the constraint pointer before selecting a list for the new clock.
Do this after validating the frequency so rejected clock settings leave
the previous configuration intact.

Fixes: 715ee1916b95 ("ASoC: max9867: Calculate LRCLK divider")
Signed-off-by: Haowen Tu <tuhaowen@uniontech.com>
---
 sound/soc/codecs/max9867.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/soc/codecs/max9867.c b/sound/soc/codecs/max9867.c
index 1e99fbd8aca2..224c195d95f3 100644
--- a/sound/soc/codecs/max9867.c
+++ b/sound/soc/codecs/max9867.c
@@ -449,6 +449,7 @@ static int max9867_set_dai_sysclk(struct snd_soc_dai *codec_dai,
 			freq);
 		return -EINVAL;
 	}
+	max9867->constraints = NULL;
 	if (freq % 48000 == 0)
 		max9867->constraints = &max9867_constraints_48k;
 	else if (freq % 44100 == 0)
-- 
2.50.1

