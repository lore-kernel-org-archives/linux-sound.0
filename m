Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.172.75.126
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996953;
	b=fxXLlapp1N/koT9KPBSHKkU+21xsVttTtS9mxrhCVe0OkV4RpCHt9tai4W7CBaAxRdDX
	 3+Gt4yTKIptvIWp0pZtB4iHnZLJsW4OLzdb8DNM7bRIqedyaLGvjmj4W8kNJuEbUxqrpE
	 /R7NLWa/5Kd0hUufdHekSrFy+pC+1Img3IcoDuc+g1WuKY7XDbOsE9tLH+xhq1F5UJxTq
	 cwKKUcBtsu6Oxfd8LQK5feMIy5i9tDmYHuTiVadwn6THNzS/xax/REYsarpbhiKBv8Qog
	 /AQj8c1EeoSgIfKgtgpqQZPWmYMgo40ENHEl1cVgUZjdvgi+4aWlrq4NfwJcxeNwGRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=yXRteCI+ouR/Y4NjKNZVn6C+ZzvHrp6R4sLWJanptUA=;
	b=FnRH3Gl1f2VitXORi5cK1N5nXVFjjhZSX0+bMDqp9fIsR76LIsF9EfbFXuqGyfQXE5aS
	 VkGOs8ttbq7QvbMAcWQ1Xrh7XYj7KqKC+yRKgu3wpyArucJIprQVI2rx8D8qhh1EuHEbA
	 nlUeH861FKXDD1G4Y437Ql6rrFt2HU2mfYn0PWs5cq80W12rlyLeuFN01HKhD//yYPxmA
	 tkA/rBbNDFxTTpVW8lgh52s3ZQ8Mud+GB+31zXyCD7f0IdS2aXtu+1E9PzsxRoUIr0ytq
	 hXGBHdIK8QuOn92phJ84psjbMWPPbd72c0kJszBaTkEd6NakZXKNuRqepkItAjwJJDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mantly.vip;
	spf=pass smtp.mailfrom=mantly.vip;
	dkim=pass header.d=mantly.vip header.i=@mantly.vip header.a=rsa-sha256 header.s=dkim header.b=NqygDdlz;
	arc=none smtp.remote-ip=144.172.75.126
Received: from mail.wgnode.com (mail.wgnode.com [144.172.75.126])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8D43606A32E
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 13:49:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8D43606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mantly.vip
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mantly.vip
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mantly.vip header.i=@mantly.vip header.a=rsa-sha256 header.s=dkim header.b=NqygDdlz
Received: from mx.wgnode.com (mx.wgnode.com [127.0.0.1])
	by mail.wgnode.com (Postfix) with ESMTP id 4jm9sh0Gytz3NtV
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 13:49:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=mantly.vip; h=
	content-transfer-encoding:content-type:mime-version:references
	:in-reply-to:x-mailer:message-id:date:subject:to:from; s=dkim;
	 t=1796996951; x=1799588952; bh=yXRteCI+ouR/Y4NjKNZVn6C+ZzvHrp6R
	4sLWJanptUA=; b=NqygDdlzceHCPAN4lVipINqP96hfuECurIdIQcONVDPhccQV
	BluXqAnvPu8lbuSPXUi2ZsEq+NTI4FGgoeVZQ/bHNLzpvWYx/KvgYDaSXTc6KrLJ
	8k2ezb+92PQoIieSst8qYOmH1LSvMu05RDTSQg9Jq90ncyxOPmtXrRcLFAHSlvVd
	YKco/L+mw5pDu8rWefj07Eed6gsoOunYZM3Y0BZokhywdy9ncojB3QfPzu1Qq2bD
	NoaW4iyaL8a7qCym1DTAoRtDbJ16AHE8IYazfnGVUE8fXO4hH5ipi4l0R96eMjPJ
	bvQL0gse2pVBhg3ct/MF4jGZl2rptCY1E31MMw==
X-Virus-Scanned: Debian amavis at mail.wgnode.com
Received: from mail.wgnode.com ([127.0.0.1])
 by mx.wgnode.com (mx.wgnode.com [127.0.0.1]) (amavis, port 10026) with ESMTP
 id mb3C9gK6oyty for <linux-sound@vger.kernel.org>;
 Fri, 11 Dec 2026 13:49:11 +0000 (UTC)
Received: from william-x2-elite.localdomain (pool-151-202-48-158.nycmny.fios.verizon.net [151.202.48.158])
	by mail.wgnode.com (Postfix) with ESMTPSA id 4jm9sd4PyTz3Nt1;
	Fri, 11 Dec 2026 13:49:09 +0000 (UTC)
From: William Mantly <william@mantly.vip>
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Cc: abelvesa@kernel.org,
	alsa-devel@alsa-project.org,
	andersson@kernel.org,
	broonie@kernel.org,
	conor+dt@kernel.org,
	corbet@lwn.net,
	devicetree@vger.kernel.org,
	konradybcio@kernel.org,
	krzk+dt@kernel.org,
	kuninori.morimoto.gx@renesas.com,
	lgirdwood@gmail.com,
	linux-arm-msm@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	perex@perex.cz,
	pierre-louis.bossart@linux.dev,
	rdunlap@infradead.org,
	robh@kernel.org,
	skhan@linuxfoundation.org,
	tiwai@suse.com
Subject: Re: [PATCH v5 00/24] ASoC: qcom: AudioReach Active speaker protection for WSA88xx
Date: Fri, 11 Dec 2026 08:49:08 -0500
Message-ID: <20261211134908.63867-1-william@mantly.vip>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cf80422e-d6cd-41ba-b97e-aadb99accfcb@oss.qualcomm.com>
References: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com> <20261210181618.29458-1-william@mantly.vip> <cf80422e-d6cd-41ba-b97e-aadb99accfcb@oss.qualcomm.com>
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
Content-Transfer-Encoding: quoted-printable

On 12/11/26 11:21 AM, Srinivas Kandagatla wrote:
> Exactly, I will be spinning a new v6 series hopefully today or early
> next week I can test full end-to-end on A16 including the full tplg
> changes and share it the details.

Thanks Srini, that's great. I'll watch for v6 and test it on the
UX3607OA as soon as it lands, including calibration, and report back
on the thread.

William
