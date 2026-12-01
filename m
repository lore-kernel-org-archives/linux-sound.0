Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.217.193.162
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796156511;
	b=gaVpFMsaLUwhYofnZ6X/+FgEhJXMLafynjSNNqmhC/is+T2hbp2oxBF1l8WiUTGaazce
	 cOClpPnQN1X3bJZE1Ns1bMUP6rw39hAKlk4RM1v54MhD57vDY+er9G7H6X7m6ARPfE2wC
	 /pnr+SleFNDQ4KKUNqZEL/RtX9owf/BTQQo6F2/Nu9bdXuTOkoimtlPD8ebQFzBUiZqcj
	 0GU4eIi4HBZ2kaniWbz9YZ146PDy2/5TdXvYnDx+DfRA/u/+ZYnUf2Zxz0bfqB1y8XOAR
	 O3Wu5NtughSZ8d3uKKX6lgCmpYBIV+OtPLsQeXxikiDB8hLPxsQ2z/coY/s6yZDCdVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156511;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:
	 X-Hostingpalvelu-MailScanner-Information:
	 X-Hostingpalvelu-MailScanner-ID:X-Hostingpalvelu-MailScanner:
	 X-Hostingpalvelu-MailScanner-SpamCheck:
	 X-Hostingpalvelu-MailScanner-From:X-Spam-Status:X-Spam-Flag:
	 X-AntiAbuse;
	bh=wlkFxh4faTYtIRQmhtOc0GTd3ueOgA58AKDsdB3kHbU=;
	b=RRN2fto1eLHLI+MxjREtiTEkqso4UzfnmujQ8sJbnpbkxjI1o/Oruuuhok3dUV9xB1Aq
	 fv7ORf6QbwRmm/e53dqP5mD6GUFqF1WMNqAVyy9UlsD4aOHI8RqadC086FgZ4irA940fy
	 E889F4evt4m4Gu5J1lYrZZPPLSwN14mmPrBXUong6v4iTLtG+Hpup3p3lXz+c9hRo9RVV
	 C7a7STNFSnOmiMTFJ7vl6w6ea4xF7e2JA5OPYPwYf5FtGngDuCcxKoAPZaq82JHhESVh7
	 WGTEvMWmLe6Y4kWX5iu/amGG7YuhdJVajIj0wMJSMZeavP+r0KkbP+KXx1esydBmwUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bitmer.com;
	spf=pass smtp.mailfrom=bitmer.com;
	dkim=pass header.d=bitmer.com header.i=@bitmer.com header.a=rsa-sha256 header.s=default header.b=nlgk4tJK;
	arc=none smtp.remote-ip=31.217.193.162
Received: from wp23.hostingpalvelu.fi (wp23.hostingpalvelu.fi [31.217.193.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 164CC606A325
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 20:21:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 164CC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bitmer.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bitmer.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bitmer.com header.i=@bitmer.com header.a=rsa-sha256 header.s=default header.b=nlgk4tJK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=bitmer.com;
	s=default; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:
	References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=wlkFxh4faTYtIRQmhtOc0GTd3ueOgA58AKDsdB3kHbU=; b=nlgk4tJKjL0ac+DmIHLCiqDX49
	eYslbwJJim+MJxOX1JelEWuJVZ2fyZ/Yc0GgSyxJWQaZjs/BpDFTu+V/pgwokjzft00VppZmJgnBh
	04uF0HTnvrNzpUm3Sb21ypAnRDDPmy4a9/rLIVbRljM+ArSihW+lB5flKLJYw/G2gcHMzzCc3rXpM
	lxvlhOBDWkHPRDOdMY2Ic8FxIkI1pRIQfDeq4pNmoS+P5LwxaZ5kHkldBBDeElSmoQ8Y+G3DttLbA
	2G2foOn1WrFlTrw7mrDoXUnuT41M+AQpWRmE98cWSYvHTecaxv+JMjqp93+l8cpAsDn3Xq0YYaL9k
	i+DU7P2A==;
Received: from 91-153-158-177.elisa-laajakaista.fi ([91.153.158.177]:52106 helo=[192.168.0.14])
	by wp23.hostingpalvelu.fi with esmtpsa  (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(Exim 4.97.1)
	(envelope-from <jarkko.nikula@bitmer.com>)
	id 1xYUM2-0000000BI1a-3MyX;
	Tue, 01 Dec 2026 21:21:34 +0100
Message-ID: <9c60a3a2-c296-4ad1-9f50-e60a3740985a@bitmer.com>
Date: Tue, 1 Dec 2026 22:21:29 +0200
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ASoC: ti: omap-abe-twl6040: fix device node leak in probe
To: Yuwei Chen <2522445001@qq.com>, Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Sen Wang <sen@ti.com>,
 linux-sound@vger.kernel.org, linux-omap@vger.kernel.org
References: <tencent_1757DD1E485ECDDE2BF777AD450553E8AB0A@qq.com>
Content-Language: en-US
From: Jarkko Nikula <jarkko.nikula@bitmer.com>
In-Reply-To: <tencent_1757DD1E485ECDDE2BF777AD450553E8AB0A@qq.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Hostingpalvelu-MailScanner-Information: Please contact the ISP for more information
X-Hostingpalvelu-MailScanner-ID: 1xYUM2-0000000BI1a-3MyX
X-Hostingpalvelu-MailScanner: Found to be clean
X-Hostingpalvelu-MailScanner-SpamCheck: not spam, SpamAssassin (score=0.511,
	required 5, ALL_TRUSTED -1.00, KAM_DMARC_QUARANTINE 1.50,
	KAM_DMARC_STATUS 0.01, TVD_RCVD_IP 0.00)
X-Hostingpalvelu-MailScanner-From: jarkko.nikula@bitmer.com
X-Spam-Flag: NO
X-AntiAbuse: Primary Hostname - wp23.hostingpalvelu.fi ; Original Domain - vger.kernel.org ; Sender Address Domain - bitmer.com

Hi

On 12/1/26 4:23 PM, Yuwei Chen wrote:
> omap_abe_probe() always takes a reference on "ti,mcpdm" and, when
> the property exists, another on "ti,dmic". Each pointer is stored in
> both the CPU and platform components of its link, which is still one
> reference per property. A missing mclk frequency returns -EINVAL with
> those references held, and the success path never puts them.
>
> Release each node with the device. An absent "ti,dmic" still means one
> link and takes no reference.
>
> Fixes: 5ef75e710b49 ("ASoC: omap-abe-twl6040: Add device tree support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuwei Chen <2522445001@qq.com>
> ---
>   sound/soc/ti/omap-abe-twl6040.c | 15 +++++++++++++++
>   1 file changed, 15 insertions(+)
Acked-by: Jarkko Nikula <jarkko.nikula@bitmer.com>
