Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=66.45.229.233
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797014163;
	b=AvwCpfNcBtQ141Pepdou3aQNZoeO0BjlkzMauNVD8BWeYkQDMxhVFwwWJle1VYi0EZo6
	 RzAGOlGZt5A3aO+esikoE+XxqaaOGUMJ1ecUcEcMC0J4KqDnUHxTWmBWFP7y3fk9JBmtM
	 KPRQkpQbnWb4iYRLLYOfo9utT2XCplBPPNOPqUESJRVCIEUEVYJ3SJ6OWMuLHx1LM6iSA
	 41bqM84ycPKuNfq6yB1u9/PVu3fVgxVkgkYtELB4a563zJdOf7sDmSQgOdBp4enXYbtGG
	 zR9PLgwTi/6VcSfyEb0OY4UVQymzLLgPYbgXHj3upoC6LXDp8m6qe0IfQ8V7cSyaIuQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014163;
	h=DMARC-Filter:DKIM-Signature:Received:X-Zone-Loop:X-MB-ID:Feedback-ID:
	 X-NS-SCAN:X-MAILBABY-ORIGIN:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Received:DKIM-Signature;
	bh=xUNtk7XTPKgprDY/OWOfgEGS9RJtQoJKEPIRwaGE9CA=;
	b=mBx0ld/M6HpWsa0Uw87Rlti9yecDzIL4lB/9QGDnIHzIfCIfPv/p57vCYPr3NK+vaafj
	 lgIJTOES0y2zypSG6Pil6y8h3Yjdmq++E7dl0IGy7MYG2ZY9kWTIe+ntPKZsqr3SoNPGa
	 I/DRFsxvCSUruEhKFhO3h3AxJnjO7XLScZh2bOHo+VyPxjRfhH4fIez6vK+m3x40obtNq
	 okBobtPeW+2C8pbZvQTh/K6znZLmZsv15KDVQ3uI/h6H8FmIEpJmUzstKSouItz2WQmcQ
	 hygPbfjZ4/fNl8eTkdQbyguYUmvn6Gli39Wo96/lyEvxelgTxFZQg7p1DorlX4Tqp0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zoysoftware.com;
	spf=pass smtp.mailfrom=zoysoftware.com;
	dkim=pass header.d=mailbaby.net header.i=@mailbaby.net header.a=rsa-sha256 header.s=bambino header.b=KNFYfKsE;
	dkim=pass header.d=zoysoftware.com header.i=@zoysoftware.com header.a=rsa-sha256 header.s=s20260409331 header.b=A54GqPY9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=66.45.229.233
Received: from relay3-i.mailbaby.net (relay3-i.mailbaby.net [66.45.229.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7FA6606A31A
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 18:36:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7FA6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=zoysoftware.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zoysoftware.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailbaby.net header.i=@mailbaby.net header.a=rsa-sha256 header.s=bambino header.b=KNFYfKsE;
	dkim=pass (2048-bit key) header.d=zoysoftware.com header.i=@zoysoftware.com header.a=rsa-sha256 header.s=s20260409331 header.b=A54GqPY9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbaby.net;
 q=dns/txt; s=bambino; bh=xUNtk7XTPKgprDY/OWOfgEGS9RJtQoJKEPIRwaGE9CA=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=KNFYfKsEN2Vzq3Bn/8sTu6I30/Pr2M+8WlkG2bvIAb89fYnt09jUPuIZvYfiMW8A9LEo6GybO
 cs5YfyT/aJEXAZBcnvghuwqtltvfFQnOfZte6WYVQcDSWIcpcRa7snZh0aOjv4RjkHTnNs3MBUK
 gQwl6PyA8tRrI7XXbSGZ1X0=
Received: from mb-nj-kvm1.internal (mb-nj-kvm1.internal [10.10.2.10])
  (Authenticated sender: mb84774)
 by relay3-i.mailbaby.net (MailBabyMTA) with ESMTPSA id 1a26663f71c000246c.001
 for <linux-sound@vger.kernel.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 11 Dec 2026 18:35:57 +0000
X-Zone-Loop: 59c22fccbc80be532b0735682a57d1240b9443698f7c
ARC-Authentication-Results: i=1;	rspamdcluster12.mailbaby.net;	auth=pass
 smtp.auth=mb84774 smtp.mailfrom=ricardo.castro@zoysoftware.com
ARC-Seal: i=1; a=rsa-sha256; d=mailbaby.net; s=detka; cv=none;
 t=1797014157;
	b=h+kpmqsXimrfEvkebgNBR7wKUlLo6eekcotHyGRm2eEtSZmTZVnR/q+1jzGYQay5/hTL3T
	yp3E6yBIwEPZFcQOTaQaehKA4801yDy4XLDLhEH/VbEmOc8pKk7KKooXtwu9bqV3+5LDpO
	WYfwO51W8yVsF++sJIEIHeUeX13x1YS50ZcRLBDL8V4lN1TPmQumAmr5mNPcaLO4OzzFGc
	gKZUlTZ0qQT+e8Wl6Q4XXvi0tnBO4AsE8dtPyIuyA86vMo9ybwR+9jtUA6L2aliVN2+JBI
	/JWCi2V4RRN9WI+Z0eJ4uC82hKBYI0+DKannMOpYJk7vYIrTBgjkAA4nAocOpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mailbaby.net;	s=detka; t=1797014157;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xUNtk7XTPKgprDY/OWOfgEGS9RJtQoJKEPIRwaGE9CA=;
	b=h45wcyQGKsygh0Cczdb36gbbUF7wZgC73jOpaaP9TIw6seVNXVq7y7X3LXc3Ihw502fWG0
	WLi5EPY0VaxcajHvr3SEfTxkarl3FTVVz7UGCVBeYzd4w94WjE84R2suq4UoFX4KAdCxhc
	YQBZK0fgYJXmxl/CTkGVUcksGy+IsjmlBK+9M+v3HiIRw27uUVXjVF8tIdKymiFhlpOTmu
	PqL2GMBz7AbxviWvTrAMdwMpcVMjh/Rc9o8mgXEBGu392oyf1FbEim7x2CMqWoGbAbU/Td
	ueEPHeRianZR6Pvvv2W0n3OckcjEOeoAGD2vMQv5FDeVMarK8Y7SBLRyalxgpw==
X-MB-ID: mb84774|zoysoftware.com
Feedback-ID: mb84774:zoysoftware.com:587c46465b425f5d42505e5a4b59:mbaby
X-NS-SCAN: PASS
X-MAILBABY-ORIGIN: PASS
Authentication-Results: mail.zoysoftware.com;
	auth=pass (plain)
From: Ricardo Castro <ricardo.castro@zoysoftware.com>
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org
Subject: Re: [PATCH] ASoC: amd: yc: add HP Victus 15-fb3xxx quirk
Date: Fri, 11 Dec 2026 14:35:50 -0400
Message-ID: <179701415056.762037.15097207617936308751@zoysoftware.com>
In-Reply-To: <31f9bef3-9a95-4fee-93d1-141fe567583c@sirena.org.uk>
References: <20261211154533.208852-1-ricardo.castro@zoysoftware.com>
 <sashiko-outbox-263897@kernel.org>
 <179700556694.290339.5545098438552350735@zoysoftware.com>
 <31f9bef3-9a95-4fee-93d1-141fe567583c@sirena.org.uk>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from localhost (Unknown [127.0.0.1])
	by mail.zoysoftware.com (Haraka) with ESMTPSA id 14D63254-A5BC-430D-AB0C-0A9ABA1241D0.1
	envelope-from <ricardo.castro@zoysoftware.com>
	tls TLS_AES_256_GCM_SHA384 (authenticated bits=0);
	Fri, 11 Dec 2026 18:35:56 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=zoysoftware.com;
 h=MIME-Version: Content-Transfer-Encoding: Content-Type: References:
 In-Reply-To: Message-ID: Date: Subject: Cc: To: From; q=dns/txt;
 s=s20260409331; t=1797014156;
 bh=xUNtk7XTPKgprDY/OWOfgEGS9RJtQoJKEPIRwaGE9CA=;
 b=A54GqPY9FRgsNkX8CI/jPmCLTqrSGZtGbw+KTp8Dt7LRPKFN6hK4aApmXF2YL2J5GmA+5M+33
 91C0r0tJcsL/5/a1ApbhP9Ps0IiZEcZYe1xIQ3ToLTa/XrcJEK1awXCbH3iJO3PdV629yP8ZLJH
 vIDCAkhcDv6ijvUGDrtkkpVFq1QP2htKwf2eMSUBrADesUu6gdW4oFIhXdfeQczP24nNM8rbGY5
 y10nxt8S3H3k2BGydxynt3NuwbDk5RfJ5G/zeAR/SzaTyXUPL6oYBKnH2ipQIDIBpDE51H91LmH
 NuuqAfEL/UAc5tYlijlhBLC5hS8xVjWZP65fxPSJF1aA==

On Fri, Dec 11, 2026 at 04:22:47PM +0000, Mark Brown wrote:
> Please include relevant context from your mails when replying so people
> can follow the discussion.  Interleave your reply with the context.

Noted, sorry. I will quote and interleave from here on, and wait for the
Pink Sardine maintainers' input on the clock-source question before
sending a v2.
