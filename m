Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646350;
	b=h1OUAdovKyF2P5ahIkKinwSlE6sHyC7FIP1rRx5Dq7VrQXd2pwilKq1PEeedOj1tzPcj
	 RwGXHwTD+wbrHwqxzTjV9dHFHurkd2jIWI/0P91cze1qCkZEoHaKGwZ/SlGBuxh9Hi0Tw
	 pSVE6r2+5ow1psOLOmcQFtaD+Ez/XDJ+xNIxvtUgCvZcOvO2q0HsjN6YUeNZfdOWM26p8
	 03f88ZKkk+sh7Y0KVGG5WIcZFqJxhBWLwZvbvLh4eDTTJ57oO8WeWRJinCQ8U31lBZPiQ
	 /9RFUvZhBualZ7//O76hR9zZnQLW0/1Nnb084f9gTcnKg6niNsgHLxyew/WAMiz6S/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646350;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:Subject:Content-Type:
	 Content-Transfer-Encoding;
	bh=s1O3LjUtRnk9VJTX4JIDQ6CzP8jZz6761XKoBi2cr1E=;
	b=hAlDhtqRoujYanonNzf9u4KiNaUoZVSQebZC8Y+0ejt52ebFS8E72UlCRyq1NkCj9g+C
	 d0xWlxn0qy1H3dIifKNiEHczr2U1mCnbKVVZygvkwswQnRxsiGfBU7sCmkkKdKa+5KtW1
	 kciwa43VSJkfgRKLdMZKNk9yjkObjdMCp6SQirjLUj6YEqC03wabVhWIQcP7miQoxxxs0
	 H5Pot+55jOivUooHQGIvzfTUuFzQ4yXQbkyFE8reqmjchjmcpMv9N0s5vTeZ0mqe8lzCQ
	 z+xrxxXKoylILZLk9YYNPZ5NDkjGbS4hqEpUezvF6AlrErfSkoHmN3hXVqtp8SygRUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FcyeHzLE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CABF606A31D
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 12:25:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FcyeHzLE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69ED81F0093B;
	Mon,  7 Dec 2026 12:25:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796646350;
	bh=s1O3LjUtRnk9VJTX4JIDQ6CzP8jZz6761XKoBi2cr1E=;
	h=Date:From:To:Cc:Subject;
	b=FcyeHzLE+BcNp0C8AGKAjJl/xcnOfOeu8yz2uSNtDqRjhV0WrIWTsheS0FUA+62l8
	 QhvE9umPPDjNLToJHQGx23jA8eqkHU/RBjubz8LZXH7z7U49EIxkrB3t4md6AZa8kU
	 yTkCkupTE8XrJmWG3cf7RtLVOXzgEp3XeMOAbJk07XOWuYXTvuds5VS80thvXKMycE
	 nlLCsi5V0fkoujWPnuQlJKTD2W+p17BnP8sG3aYIrx8HaOW3rcc/66PWlRFSiWiuQS
	 PyFRgc3rEsKxzoEtbA0nQHYvXW1hueAmNYWYCAE1KFi/FH4NC0+LSQwuVYqz3rLN0m
	 MY0Bzf/gZF/FQ==
Received: from ams-compute-01.internal (ams-compute-01.internal [10.64.2.61])
	by mailfauth.ams.internal (Postfix) with ESMTP id A1A97198003A;
	Mon,  7 Dec 2026 07:25:47 -0500 (EST)
Received: from ams-imap-19 ([10.64.2.39])
  by ams-compute-01.internal (MEProxy); Mon, 07 Dec 2026 07:25:47 -0500
X-ME-Sender: <xms:yqUWa6xGpaU9Ztz_95QM8pHb5ccd5lwoz9-oU0wQbg4Xj3k6Jfe_4Q>
    <xme:yqUWaxFz_C6GjPijFbDGQBVd4jLwRoAxN8YP3I1bCd_nuBkR7ctACshroV7dJXoLD
    xnCOAc1QjKQ22mp-fZXfRwCOF5RJOCmgkLP91ECGT682zftUMqNv5rK>
X-ME-Proxy-Cause: dmFkZTGCxxLmO+DzHRVPCwL1bZQHyciQ628Hl/l04CUWDWCPAdFXFgb7K2tCrZj/+2NG/K
    03PNf2lIW8gtjbQWa8NonrSFHxCwlUjKLLnSuCBTLfeIwaRSOgKtCMLTb+KRrXChxxdtEl
    GApbtUJJRbKDXSgPrG37F+feMWyFIWY1uY2P/EJp1AJAMHh3RGVI/zUoOnVMhVgJmYqgP5
    bfg0xzir58gqbuUxXgsbywrN5LPfYW4ken4y8TOkZcdsZDAGkXONrfhdSMI8KBYThfV0R8
    WdK9d77ForlSk9TpRhYummMuAjQsu3NJMW1MxPRYuRGpXoOiHntybK7iGa/1BSs7pAlaFg
    RtTYQErPqeC+jEr0xSr4O/MVGC1dKeE8hsRIBmgKlbGv5VYarXbNHeZhWLFyDuhbb3Va9W
    yiDlOyxNfD7xiSanmMHlBBv5UEWvPe5ZO3syMuxcPmgUVAKumWgA/jNtRHDp4Y1lZP4Fbv
    ap2SLhUlGV5DNyCkuypvdFIDItSr3WB/4L7L6kzU6DoidMQUaERywMwN6UmAM5D6A3dzfs
    0vj6orUHdhzX7dOrfHILMbgNdeZj+wZKEmlymvCRk+sGuDxCSCMHnTv8M4yxtLsaHeU2xm
    A+WyKWhdlcOxkQc51OWMu8RzOZqpxUbcSBBSHqIoUjQjftERtt+XkeUkLReA
X-ME-Proxy: <xmx:y6UWa2niXhJNJJlftPYKiahewb88oJjnFHDm88T13rH_pbmQZekidw>
    <xmx:y6UWaxj-DdAJW3VKrScsYJbdSduPeE8gFAzGnkNo4aTOeK5mtXBA8w>
    <xmx:y6UWa-caIn88YmvBOI9xES_ZYclVT1SuDaPhQs7-7aUK8zpRrMVSFg>
    <xmx:y6UWaxhuksjr2syiOK3IWsI0jWw0p-MRMdASR5hmDlhT5bX_hdaEyA>
    <xmx:y6UWa2w_2KnhsNuJJ60WNXNEVeeZGMRjpLapigorNzS18TabbSruIjjb>
Feedback-ID: ia3204a8f:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id EA9962F8005C; Mon,  7 Dec 2026 07:25:45 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 07 Dec 2026 13:25:21 +0100
From: "Imre Kaloz" <kaloz@kernel.org>
To: "Takashi Iwai" <tiwai@suse.com>, "Jaroslav Kysela" <perex@perex.cz>,
 "Thomas Bogendoerfer" <tsbogend@alpha.franken.de>
Cc: linux-sound@vger.kernel.org, linux-mips@vger.kernel.org
Message-Id: <31cb951a-bc28-41f7-ae8f-87413a26eeaf@app.fastmail.com>
Subject: ice1724: identifying the SGI Tezro's on-board VT1724 (no EEPROM)
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Takashi, Jaroslav and Thomas,

The SGI Tezro tower has an on-board VT1724 with one AC'97 codec and no
EEPROM, so it reports the chip's own subsystem ID, 1412:1724, and
ice1724 sets it up as a Chaintech AV-710. With a "tezro" model and a
matching EEPROM image it works, so the question is how to select it.

I could match it ahead of the AV-710 under #ifdef CONFIG_SGI_IP27, but
that puts a platform #ifdef in a PCI driver and turns any AV-710 in an
IP27 or IP35 slot into a Tezro. I could also take "no EEPROM" to mean
Tezro, but I don't know whether every AV-710 has one.

I'd rather do it on the platform side: the IP35 code knows a Tezro
tower before PCI is scanned, and the chip is always at the same place,
so a header fixup could give just that device an SGI subsystem ID
(vendor 0x10a9). ice1724 would then need to use
pci->subsystem_vendor/subsystem_device instead of re-reading config
space, and the Tezro becomes an ordinary table entry.

Would that work for you? Thomas, would such a fixup be fine in the
IP27 code once the IP35 support is in?


Thanks,
Imre
