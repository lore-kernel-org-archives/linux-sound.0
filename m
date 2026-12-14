Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797286257;
	b=uy4kC7w8KGOzVOn29W4WQwyV6K9OhleTc/ePGTytVjcyHJbWdmn1l4ejKBVh2HOqpaC5
	 sEVp740kn9m3IMcMV92YE8Rrzx1goKrG8GUZovRAuyYfU7ErA2fD3yqWVjeQYDrxdpe1u
	 TicJNELpq5Dpl7Nq6WgCiqAqUL4YxcspNDUZ9T/i+5PFlZKsAaN1/4O4ZmAbYKTdSn06O
	 BA0Tr1H18AzyQopCMR2OyVSdaiNPyLtRYrhCwIeNVhW7mUXmhaOWp9SOPB3BfxoYYvoEs
	 kjhJ9c3W7Xao5hPdAcnG8aozjX7pEcFKGU2Y50kcRhgZ43tBNLS/ZW5HJZhLOu4eJJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797286257;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=CLuUOmxKZoiWbbpR1j6LFtNKg3Vctm3YVcadTBGzP+0=;
	b=ih4WZr9ar6ieQmizOgP34TjiPMtKE2V06FY9sN7lq+wBI+r2tlLsMVHM5yhxjw3O3I41
	 upSH1LmclOAH0PiLcGaR6lfhuogm9PmT7DQgMFQFaEOE34+gFm3m0XUjzYP+zOjeCsIDs
	 qgRk/EBUxMMpqucwFtwEZYrkBft9+TeG9hcTeuDoIJZc62C8/+cK7aAug18pOAyB4i85a
	 AL/hFeMqtbIpKuuETXDEgMEj1hmHtI1zhCb3BmCWpyqR+480wEI6eatsl0Dn3q/FDr+jG
	 YAj8F0b+nJM30kjdLozY8xCJx4QyG+Jl3OysJ3qT4OpwhhretpE5i8wbDdgjiNmDsFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MrbbDl8i;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69E5A606A31D;
	Mon, 14 Dec 2026 22:10:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69E5A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MrbbDl8i
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Sender:Reply-To:Content-ID:Content-Description;
	bh=CLuUOmxKZoiWbbpR1j6LFtNKg3Vctm3YVcadTBGzP+0=; b=MrbbDl8ixnk4T40ZU82PZ+GZOA
	pZfMsj4PyrEb0FqfIIFE30CgTp5Xx8ClSY+q4jSvRKLGe1eLnx3gDQXSleq91WENI8fZYph7MDfdF
	tKsIbwuka2jEdm4PibHOE0aEMwU2CBP+RPYtnjUiwAWwy3moy/cS2Cfw+GaiLr8lPPvaH3sFFFzsE
	ZYr1o5CQeYffgT9KzsHNHLt82B8IY2CZj/tGS8EZSl6VY8+wAMt94nE79MHAF7s1MoTsolR51c+9o
	mwylKQ0ioOvuS8U4PZVDh8cad3ECWYzZpzT9GAXdoXD+mYpC8Y/PkHw1G4UO0avIfq52YgS4GKrtF
	8Axm6hBA==;
Received: from [50.53.43.113] (helo=[192.168.254.34])
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdEFy-000000091Nv-421q;
	Mon, 14 Dec 2026 22:10:54 +0000
Message-ID: <2dba1b7e-794e-4b92-a71e-dd7754ba65c0@infradead.org>
Date: Mon, 14 Dec 2026 14:10:53 -0800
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
Subject: Re: [PATCH v6 01/13] ALSA: jockey3: Add probe skeleton for Reloop
 Jockey 3 DJ controllers
To: Frank van de Pol <fvdpol@gmail.com>, tiwai@suse.de, perex@perex.cz
Cc: corbet@lwn.net, khan@linuxfoundation.org, linux-sound@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261214182100.412414-1-fvdpol@gmail.com>
 <20261214182100.412414-2-fvdpol@gmail.com>
Content-Language: en-US
From: Randy Dunlap <rdunlap@infradead.org>
In-Reply-To: <20261214182100.412414-2-fvdpol@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/14/26 10:20 AM, Frank van de Pol wrote:
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 80912177a33aa..7e746de948e27 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -23698,6 +23698,13 @@ F:	Documentation/filesystems/relay.rst
>  F:	include/linux/relay.h
>  F:	kernel/relay.c
>  
> +RELOOP JOCKEY 3 DJ CONTROLLER DRIVER
> +M:	Frank van de Pol <fvdpol@gmail.com>
> +L:	linux-sound@vger.kernel.org
> +S:	Maintained
> +W:	https://github.com/fvdpol/alsa-jockey3
> +F:	sound/usb/jockey3/
> +
>  REGISTER MAP ABSTRACTION
>  M:	Mark Brown <broonie@kernel.org>
>  L:	linux-kernel@vger.kernel.org

sigh. That entry is not in alphabetical order, but then the one above
it is not either. :(

-- 
~Randy

