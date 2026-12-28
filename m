Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=61.135.153.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798451495;
	b=ZMFxQnbPa1+GFykkzAr/Pi6PGeQbm47mH5Q78r6VIVhsB+ec65v+wa3DwDbEwJFQs9zW
	 Hu37xEoj7RFnOwxzMkIuV2XUvZtenLqRYfJdDBlbyWxCTwvpawE4/Pcl+BGXh7ZT3/cDT
	 2jcSJZsdhG/ULD0On79KPt4EBLfivmWYtyxZK5ArJH5iRFMy7nywUTYuZcvipkpDKQnYy
	 QTP6lUgLx+YB7O6NveoMrTjX96CQ4YojLUfwJe/aEsGWODQ4R+qfHM0+vSc4WdOWp0Z/n
	 jiw4gg2Zf66W1qV2TnTv/s0+TsKTVtB7CLY0snyZHqpkwD2I79AOuF7pdp4x+TcamYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798451495;
	h=DMARC-Filter:Received:X-Sender:X-Auth-ID:X-SMAIL-MID:X-SMAIL-UIID:
	 From:To:Cc:References:In-Reply-To:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 Thread-Index:Content-Language;
	bh=NfVFSUYCQyYljJ9wDKgyBOunpo9/QoVgwX7IA5spvjk=;
	b=ftqmyIYN7ZDPkJfsgk6hP3EA//l0qxSbuu2aFTyb4zqgMn2EbzmtCxcpluMMfMkfQkKN
	 b/ZSAyElQAy21Ath8CyUO5c/hnARDJP+auACh/qr7AfUEVyMtPcsCVWlP4VXxC3MSF9eZ
	 d8W045FfCrtm/8KacoCXeHsTtc3UGjv/2JVXmYH/F6hMxCcehN4EK6bt49OkTT/HFI/B5
	 EdMFsXlRb7dzHOz6riWzUVy9Xz6H8BehHVCofahXyD+aOpGuurybbGpbmT/vAkCq7PZBq
	 eBKkzgXYsw9mhGvbeRtz1NZqZYKnQ44YPAFX6LJkv0ceuRThQP1Z5se5fgODRLUzijw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=everest-semi.com;
	spf=pass smtp.mailfrom=everest-semi.com;
	arc=none smtp.remote-ip=61.135.153.176
Received: from smtp153-176.sina.com.cn (smtp153-176.sina.com.cn [61.135.153.176])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D15B3606A682
	for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 09:51:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D15B3606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=everest-semi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everest-semi.com
Received: from unknown (HELO DESKTOPQJC4P40)([58.38.107.94])
	by sina.net (10.54.253.38) with ESMTP
	id 6B3231190000056C; Mon, 28 Dec 2026 17:51:21 +0800 (CST)
X-Sender: zhangyi@everest-semi.com
X-Auth-ID: zhangyi@everest-semi.com
Authentication-Results: sina.net;
	 spf=none smtp.mailfrom=zhangyi@everest-semi.com;
	 dkim=none header.i=none;
	 dmarc=none action=none header.from=zhangyi@everest-semi.com
X-SMAIL-MID: BD4166C4F3BA49659719CF2885DEBDC8
X-SMAIL-UIID: BD4166C4F3BA49659719CF2885DEBDC8-20261228-175121
From: <zhangyi@everest-semi.com>
To: <alex092lap@gmail.com>,
	<broonie@kernel.org>
Cc: <lgirdwood@gmail.com>,
	<perex@perex.cz>,
	<tiwai@suse.com>,
	<linux-sound@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
References: <03d601dd9678$8f217780$ad646680$@everest-semi.com> <20261228092820.3731118-1-alex092lap@gmail.com>
In-Reply-To: <20261228092820.3731118-1-alex092lap@gmail.com>
Subject: =?gb2312?B?u9i4tDogW1BBVENIIDEvM10gQVNvQzogY29kZWNzOiBFUzgzODk6IA==?=
	=?gb2312?B?a2VlcCB0aGUgcGluIHB1bGxzIG9uIHBvd2VyLWRvd24=?=
Date: Mon, 28 Dec 2026 17:51:22 +0800
Message-ID: <03df01dd96b0$ff868780$fe939680$@everest-semi.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
	charset="gb2312"
Content-Transfer-Encoding: 7bit
X-Mailer: Microsoft Outlook 16.0
Thread-Index: AQGGeqdsH25f4rWuVukktRRhuNwNrwHpbRn5uBEguuA=
Content-Language: zh-cn

Hi,

>OK, I'll drop patch 1 if your fix works here.
>
>It's odd though. Replaying the writes from es8389_remove() one by one
>with i2cset, the codec stays at 0x10 until the last one, 0xF2=0x00. Then
>it's at 0x12. Writing 0xF2=0x7F at 0x12 brings it back. There's no 0x7E
>write to ES8389_RESET in between.
>
>Only writing 0xF2=0x00 while the codec is running doesn't move it.
>
>Is ASDOUT also the address pin? That would explain it, if 0xF2 turns off
>the pull on it.

I checked with the designer, and you can change the ES8389_PULL_DOWN setting
to 0x10.
This won't cause any other issues.

ZhangYi


