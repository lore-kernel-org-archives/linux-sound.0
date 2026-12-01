Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.58
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796098154;
	b=sSukrvpIkpB2ZWjw5ExGgKOojUH5RpmMgrBT0QAd6Mh6FAgrDFO3X5LdYbVez25999kL
	 0MozbFNlSQlHi1HT6CFzPkmgMpmn5yfIzeZzas1zsqUHRyKAqf6riq0fEDLCvgJ5TGK56
	 QaY4g3H3IZ51O4+Ca3nZ+dUQB1zNVLLldoZQFLJ/hjcf7CkbDRDq0NENraNA+7RSV040W
	 aMPmqN+LypUKV8y2PoZfaV414sCtUAl5tpUi9IO62yEcvsCn0oBmE6YwTHj1IBbj39Y5F
	 FWGEJZCGQZCYgrfZLAujo2ZqK/FBiHXtzntPXFekHik6O30DYGKA8E6TKedbYcGeOng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796098154;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 X-Mailer:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:
	 MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=cT39G3thhuf5IgqxMEz0zp5UwoqomqAkFab67Su1xQ4=;
	b=uHqHyrEkRUQ2r9y2UcPQtljS4t88GWvjYpQ0VI3N/IUdfnIIdAHous41sqGR0oZXI4LI
	 AK7CMjft1B0rpOH4lN2xeLLUlICeyzZU1xJfzncGq4+ankwaO/yJV3uNk0t5CD0DPl3Cq
	 E4br1kR9VUfqIcx+RdHtqmWWfw22HUAXzErFwUaFinZNoPJcRIC5Y4vV26JOht9mky7up
	 OPbvuZa9lWHLhx2V3GhdCnT06PKe27CgMKLX8EfAYzstbWWzK9FwhJe/giG9DHkxlNMRy
	 brp+ffGeY48fkRBfiiwoDd2e+BqLyYXXPBhnggSdCVDQRWjAeF6ILliIoR8AtZAGEKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fqwqf.xyz;
	spf=pass smtp.mailfrom=send.fqwqf.xyz;
	dkim=pass header.d=fqwqf.xyz header.i=@fqwqf.xyz header.a=rsa-sha256 header.s=resend header.b="b/+eLAV1";
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=cNx8SlfR;
	arc=none smtp.remote-ip=23.251.234.58
Received: from e234-58.smtp-out.ap-northeast-1.amazonses.com (e234-58.smtp-out.ap-northeast-1.amazonses.com [23.251.234.58])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FF6B606A320;
	Tue,  1 Dec 2026 04:09:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FF6B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fqwqf.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=send.fqwqf.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=fqwqf.xyz header.i=@fqwqf.xyz header.a=rsa-sha256 header.s=resend header.b=b/+eLAV1;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=cNx8SlfR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=fqwqf.xyz; t=1796098152;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=cT39G3thhuf5IgqxMEz0zp5UwoqomqAkFab67Su1xQ4=;
	b=b/+eLAV1ZpkIj+OQrshqPHgQX7ESoVQlEsX4qxlITkG/SP2teDeKnMLtRag207tf
	ZXW1Y9AzIbsmvjEwecghdtPe9pPdPqBSQ1iNWmdkqTKsESWosnSn8KE6vuXkxtg3eIx
	P3kMzIl0uj1jVOdM6rR8fHxWO1qEKDL8fgrnk6Dw=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796098152;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=cT39G3thhuf5IgqxMEz0zp5UwoqomqAkFab67Su1xQ4=;
	b=cNx8SlfRsgA/I/G9qgqAuNQJBnIKtCala81RoTbjCGNJZhjX1aUvesv48KKyqL7J
	giPNptIhBRKmcoBXdYizYVSPnbuzhacrFq/7uovAYX9eTNCF0ap11L4fQkGZ80Z19Jx
	RqfZgPXOEFAFO9OsUlr8wsBdUZvsBEjqrvL5nxSQ=
In-Reply-To: <tencent_9CA73AC0C75FAB4ACEFAB4A27A4823DD4C07@qq.com>
References: <tencent_9CA73AC0C75FAB4ACEFAB4A27A4823DD4C07@qq.com>
X-Mailer: git-send-email 2.53.0
From: Jizhou Tong <fqwqf@fqwqf.xyz>
To: 1298662399@qq.com, pierre-louis.bossart@linux.dev, 
	ckeepax@opensource.cirrus.com
Cc: vkoul@kernel.org, yung-chuan.liao@linux.intel.com, 
	linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] soundwire: fail slave probe if IRQ cleanup cannot be
 registered
Message-ID: <010601a22fcad68c-8f15301c-bf89-4150-94b0-6ff3b86dc679-000000@ap-northeast-1.amazonses.com>
Content-Transfer-Encoding: 7bit
Date: Tue, 1 Dec 2026 04:09:12 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.ap-northeast-1.6BGMgStFQE7EJYq5syaCRzdneEHVt/+DAaGDrqUmDs9QLO4/SllUBZ3fHvnZ8rcAX/3IjUyTRgi5JFZsWrikFHwlPJqCkqEMlxDFM4JXh+ycxH/J5Tudg5bGdz6h4331g1L1EFsGR8kuYNfGLsrxz4Nym4YXoPcZxeVkrHry4Zx21n8vEVLEjc7s+OCM8PU9:1.ap-northeast-1.DTXDV/V9GPBWozcllKo8innbNB2qs2O/3F8XZSzd9ZM=:AmazonSES
X-SES-Outgoing: 2026.12.01-23.251.234.58

Hi Jiawen, Pierre-Louis and Charles,

Thanks, Jiawen. This covers the probe issue from my RFC. I agree with
the explicit dispose on devm_add_action() failure. Keeping IRQ 0 usable
also preserves the CS35L56 probe path.

Pierre-Louis, I checked CS35L56 on afd88e7ad781. On remove it masks the
source, reads and clears the latched status, then frees the codec IRQ.
The outstanding case is a manager thread that has already sampled
SDW_SCP_INT1_IMPL_DEF. The bus dispatches the domain IRQ before checking
slave->probed. Masking prevents new events, and free_irq() waits for a
running handler, but neither drains a pending dispatch that has already
read the IRQ number. Clearing slave->irq on release helps later readers.

That's the mapping lifetime I was trying to protect. The codec's
disable_irq_lock covers codec-local state. I haven't seen this race on
hardware, and I think Jiawen's probe fix can go ahead independently.

Thanks,
Jizhou
