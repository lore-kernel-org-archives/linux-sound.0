Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797204010;
	b=2aI0cHW6Ltdj2wWbAp4IQF3EpaHgddIgxPuYyAPCKfZuCNBahAjL0J4ZSWpwZEi4BoQo
	 GFNhMipfWLNx7IVO2huCqYlVh1MNcQFVlznid7Addr2nkQm89cSKztZBaHeY0h7I8nxSS
	 wx0iHx1BTKa5RzBjUqcZ1f4T11TNi++nSU5t6bMhxk1pkEYbwo3/pllw1jVM6lAzdyIIY
	 nVHYIVCO1LQvjqwSjNIvi1xaoAjrdo/elWLiYw5CzF8dkGjvY5RKLwvvX2Oq7Z8ZIFeMi
	 bbFJ/lFt8/ZId0tblRiOiNE/xtlQlzvDaIbbw2jpYjHFdhyCWxtBI9RU8SYY28fnvLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797204010;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=1LFV5YXQWnZcdgL3/i2HL5mS4ovXCLez5QGrzeD4AU4=;
	b=HbycNBPp1WfCZwcEDF9RAkA5gJCT4tq6/pywETRYqxwS5pGkAle0C54rXvGAunOu8fu5
	 xSYZSP7feXjNzuTN66s3H5TdZiMAfYVBmwkBN7FEY2NM6N4ugdVyPSOE+/kuUG5+DdlIf
	 xfXjBdAEhV75lyxebvxs665T58ih9F4hZeS/nRf6cRa1vcAb+j3Mk1Bvy9XITCvGbavkL
	 Rd0zjgD2VbI1lluGVtncomHi0kqTSw2QWNfBSumXHGtFJTPbzdPYJtapEibihDgjVFoSj
	 /ACXAdJDFz+k+7/GgmR6NnDOqa+OKJt920JzyDKooAwPVWrjnN5KfSk2FIOQmh5sqeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bpVXkkjK;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0F4F606A31D;
	Sun, 13 Dec 2026 23:20:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0F4F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bpVXkkjK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=1L
	FV5YXQWnZcdgL3/i2HL5mS4ovXCLez5QGrzeD4AU4=; b=bpVXkkjKFw5qn9ZrtF
	jUznBztozJXteio7uUQL3WsUcCiex1T7bcWl5j7D2+KlKptS/VkUOjegnoZhp2/V
	/YBd1bYZbOerjxJmDpNym7FehreA5VpvCN9vv0FBM3JRBLEvlpnkGcxCgdbO5zHP
	yz0J7A5VEoi83Yt5kUX1JQARQ=
Received: from localhost (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgA3SCcKKB9r5tAvLw--.53320S2;
	Mon, 14 Dec 2026 07:19:38 +0800 (CST)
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
Subject: [PATCH v5 0/2] soc: qcom: apr: let drivers install their callback when ready
Date: Mon, 14 Dec 2026 07:19:35 +0800
Message-ID: <20261213231937.8635-1-zy349931@163.com>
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
X-CM-TRANSID:PigvCgA3SCcKKB9r5tAvLw--.53320S2
X-Coremail-Antispam: 1Uf129KBjvJXoWrtrW8AF43CryDtw48Zw1rtFb_yoW8JrW5pF
	ZI9F98KrykJrWfAw13Jr48GF1Yyr4fJFWUKrn7K34Y93Z8GFyUJry7Za4jkF47XrWktF1j
	yr1rGry7GrWDCaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0piCD73UUUUU=
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6Quus2sfKAsJwwAA3i

The APR bus installs a driver's service callback only after its probe
returns, so a reply to a command sent from probe is dropped.  q6apm sends
APM_CMD_GET_SPF_STATE from apm_probe() and waits five seconds for the
reply on every boot.

Patch 1 adds gpr_set_callback(), which publishes the callback with release
semantics and drains the receive workqueue when the callback is removed.
The core uses it for the probe failure and remove paths, and installs the
driver's callback after a successful probe only when the driver has not
installed it itself.  Patch 2 makes q6apm install its callback once its
driver data is in place, before sending the query, and publish the q6apm
pointer to q6apm_is_adsp_ready() only afterwards.

Tested on the Xiaomi Pad 6S Pro (sm8550): the query is answered while the
driver is probing and the boot no longer waits for the timeout.

Yong Zhang (2):
  soc: qcom: apr: add a helper to publish the service callback
  ASoC: qcom: q6apm: install the callback once the driver data is ready

 drivers/soc/qcom/apr.c       | 47 +++++++++++++++++++++++++++++++++---
 include/linux/soc/qcom/apr.h |  2 ++
 sound/soc/qcom/qdsp6/q6apm.c | 24 +++++++++++++++---
 3 files changed, 65 insertions(+), 8 deletions(-)

-- 
2.56.1

