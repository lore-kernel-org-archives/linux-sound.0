Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.31.198.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798835869;
	b=c1gfcdf7euxuChkytQcjCenBdR69qmnyutLMP+YBI4gXpf22hGzExWFqYr6484bZzcHL
	 iA3Qxfs5oIbMHFwcfS8PWj5t4hod79K2KV+hQYPsnJcnmc8fy25T9J5w/D5G2butLou39
	 TkauzSYeg6UCjQH4NtfWdaWaY1RU1nYE8ubSUb3sAiaeyJVL1GPJavnUAQ0ig0EnMVru8
	 lmJVDJS5L33tKVcpY2Bpa8/bsKegggxRItK6j29nslqzmvv9kfek9ER0EGP6YoldBAXXu
	 koRc1rvZgrsrF4shedz9ZMdkX9ckWIHZxho6Vi7Xu/VmfZr9NgMfvDw6na93MofcS5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798835869;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=voM9h1YYpwowt0zP1a5U2AUSZIcwnlKgJMXpyJ4wFMQ=;
	b=gWqY7wZtVnHeEzb5Zn8mI76Yk7ZYCP8vlJvdB9jh+4cDrF2wd1IG5shue9b/pXVJ2k3E
	 Jbxa2irw8YloTG3ZZO1EGm8ydHPi/xKShwknA52SZ6duPx2U8ocCuukp0g7uGdXuJl/9o
	 VGoTgjSPA/jsu+Fff/Je2mAU2uG3EX5IVwWWNqM3O83fVoHNWfqJdhdllqruCESC9YwKY
	 LwLk3j6N31RFJvQhPLubq0rfAQK1NDcGRHO1p32i/AKxgmXGyN/EqD/yoqy+zgiPhokUK
	 /teIcZXoF1hy1dYxAHrcn9Vx0F5K+Buj/1nlqPfejcrCBhqZ5SI/ZHuYC3uQ5xD315g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=minlexx.ru;
	spf=none smtp.mailfrom=minlexx.ru;
	dkim=pass header.d=minlexx.ru header.i=@minlexx.ru header.a=rsa-sha256 header.s=dkim header.b=GwydghNa;
	arc=none smtp.remote-ip=31.31.198.150
Received: from sm24.hosting.reg.ru (sm24.hosting.reg.ru [31.31.198.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B181A606A31F;
	Fri,  1 Jan 2027 20:37:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B181A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=minlexx.ru
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=minlexx.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=minlexx.ru header.i=@minlexx.ru header.a=rsa-sha256 header.s=dkim header.b=GwydghNa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=minlexx.ru;
	s=dkim; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:
	Cc:To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=voM9h1YYpwowt0zP1a5U2AUSZIcwnlKgJMXpyJ4wFMQ=; b=GwydghNakpvPKsujWewBCtnYJQ
	jVqbgbXfM/n4T6TXaYLn1q7wh3nBm2SpKau+r+jrR+04BpMChDsMvZalKdld4pJH0AuUXu8r7X0uc
	pkBeEyg+67lu9bcgUfRvkXC8ZG9qgy+2PZTcbOCWhnyzIUPkHV1kvcuCZcqJrUy1FQbs=;
Received: 
	by sm24.hosting.reg.ru with esmtpsa (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(envelope-from <alexeymin@minlexx.ru>)
	id 1xjjNd-00000008ano-2sB6;
	Fri, 01 Jan 2027 23:37:42 +0300
Message-ID: <40db3be0-7a91-4a94-b102-009877742cac@minlexx.ru>
Date: Fri, 1 Jan 2027 23:37:41 +0300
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
Subject: Re: [PATCH 3/5] ASoC: max98927: add the MAX98937 register layout
To: Miguel Sobral Teixeira <mest2011mest@gmail.com>,
 Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
 Takashi Iwai <tiwai@suse.com>
Cc: Ryan Lee <ryans.lee@maximintegrated.com>,
 Franco Ortiz <franqitto@gmail.com>, linux-sound@vger.kernel.org,
 devicetree@vger.kernel.org
References: <20270101134048.59477-1-mest2011mest@gmail.com>
 <20270101134048.59477-4-mest2011mest@gmail.com>
Content-Language: en-US
From: Alexey Minnekhanov <alexeymin@minlexx.ru>
In-Reply-To: <20270101134048.59477-4-mest2011mest@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 1/1/27 16:40, Miguel Sobral Teixeira wrote:
> From: Franco Ortiz <franqitto@gmail.com>
> 
> The Redmi Note 7 unit this was written on carries a MAX98937
> (revision 0x43) at 0x3a on blsp_i2c6 as its speaker amplifier. It has
> the MAX98927's register contents at different addresses: three status
> word registers are inserted at 0x20, the DRE control register is
> gone, and global enable, soft reset and revision moved to 0x0500,
> 0x0501 and 0x0600.
> 
> Add a "maxim,max98937" compatible whose regmap translates the
> MAX98927 addresses the driver uses. The address map comes from the
> GPL-2.0 max98937 driver in Xiaomi's kernel source for this phone.
> 
> Tested on a Redmi Note 7: playback through Primary MI2S. Current and
> voltage feedback (speaker protection) is not wired up yet.
> 
Thanks!

As sashiko noted, I can confirm there is an error about debugfs
entries conflict:

   debugfs: '1-003a' already exists in 'regmap'
   max98927 1-003a: MAX98937 revisionID: 0x43

so it's probably worth fixing.
But it does not affect actual sound playback, and my phone can now
play sounds on its speaker!
Tested-by: Alexey Minnekhanov <alexeymin@minlexx.ru>

--
Regards,
Alexey Minnekhanov
