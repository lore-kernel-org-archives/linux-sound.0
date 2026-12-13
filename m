Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199402;
	b=JpEGK2XpJToPIBmkMLNPwu4yBKSKw3+eVl66TRRDstnYPsV98Lt93uwnGXe1TNmpMRw4
	 g19S8LtP7lYF47u8e6Cv2F2kfi6E1570+ttUybdZe8pe2NRl548C3/1fRowp0pobD6Kad
	 pvDF/ssk6t1bUtKrAq0Pggo4eSRi9hV9x44hwHSG2BXn3/yJflROn7xNsfO02iLFh48ee
	 CkvG8d07Z8i+xLgfP0BLxF4Yy0eGwwHu+4ze4ISiS/65dnkWCAze5CoVPuz+lbhbUOt5H
	 xbde4zmXvD8pu6Lmc5Vl35bN+fVHTs1eHUwih+PeoxRARh4xqLMt1yiomBJcxElbQEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199402;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=EfA/5E7e+t9PjCapxTMntRuIkQIxVUpEOx7Bj4Qf28Q=;
	b=Pd2a9psZodeh/YI2n6j0MD5gJf5JaDp0imxrqovMWOlf36cvdD/E7uIZKnFOTATvqd8Y
	 q8bTXmupIoA5xnJqQSEyGHXe2AcqHRvNoRnWAvOcODFL3vHgGc1PkEFAD7GdTa6P4KBkn
	 XlKlEMLW0ORS1ImqjR/MAgKQoS9qBXoylz0zReDYi9n85+8VG1XodZxCWD7qz8AfqZGUg
	 4cwJfA1IYj3kLconUHy6OulO9u+74i9hqeDgN6Rc4s+Xkw4aAzC8uDtzxcjpjMaFUgEyh
	 CZg/pXKyMp0IASrpK1pYjKNlAc8bnYLZkDKlnetqTTnarTCt3jihHCP0uCCuzgJnxzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=aXg7gTJA;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F0A6606A31D;
	Sun, 13 Dec 2026 22:03:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F0A6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=aXg7gTJA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Ef
	A/5E7e+t9PjCapxTMntRuIkQIxVUpEOx7Bj4Qf28Q=; b=aXg7gTJAn7XtW+bqJT
	uezcuigHZd0NX1Wf9HG6djU+MY8YrNZJlq5CCPTQP7F9Bw3pKMVpcJ/5LWqbtpBh
	jm9DXSxBnWj6pjyt24U191KW0L6oRZNapftqVlhrYvy9p+jMsDnsU+c180aYPbeW
	lU0fT7ppVGTPzOPEWv3YeVFe4=
Received: from localhost (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgDXndkMFh9rsQK9KQ--.29270S2;
	Mon, 14 Dec 2026 06:02:52 +0800 (CST)
From: Yong Zhang <zy349931@163.com>
To: broonie@kernel.org,
	srini@kernel.org
Cc: lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yong Zhang <zy349931@163.com>
Subject: Re: [PATCH] ASoC: qcom: q6apm/q6prm: publish driver data with release semantics
Date: Mon, 14 Dec 2026 06:02:51 +0800
Message-ID: <20261213220251.6642-1-zy349931@163.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-267332@kernel.org>
References: <sashiko-outbox-267332@kernel.org>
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
X-CM-TRANSID:PCgvCgDXndkMFh9rsQK9KQ--.29270S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjTRtGYpUUUUU
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6Q0rMGsfFg3+vQAA3T

Hi,

I withdraw this patch.  The APR change installs the callback before probe
only so that a reply to a command sent from probe is not dropped; such a
reply can only arrive after the driver has sent the command, and the send
path orders the driver data publication against it.  The drivers already
handle a callback that arrives before their data is published, so no
barrier is needed, and open-coding the release/acquire pair on
dev->driver_data is not the right interface.

Yong

