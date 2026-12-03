Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796288741;
	b=JW/or2P/O2YnG7HdXaMNCcW4j9oyK2p5R9mQ9HdNKZt0LUfCQCtT/XZHvQWGEPjohV1V
	 UNMV1sem7YHQVd0WYJ2eibAMvuW5YLYy2gSd1EjiAFVnBFfuv+YOiDGcA0Sbyt2sJSnOe
	 PDbMdVUB+D1dkqAux7NJkGQSF56ajtRKqOKdB1uKAFCd29OgNFU/jfrrKPP/a5zm1G7rd
	 CbSXIWuulRXez8Hm8Bqu4lvibQ7WpY74GxQ5/5i53JsMmdNRC+mEnUOSBBnsVDDzk55WB
	 FocscnHdpkun1MXzmS+9wYbOehxOFJhrgFMW/Ehdl0vsCa7VzoFqcmfj+tBQ6ME7nHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796288741;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Date:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version:
	 X-MBO-RS-ID:X-MBO-RS-META;
	bh=CYV5X+dXQfTJuS9zPzK/2k5MwWljf32ZlrcjuBqgRrw=;
	b=nxmOBOF8HVVgaQdNAhGIJGhMUvYl1QVq/xDXIufeffEYIz9YcolMbqmVRqU5A2TVm6hw
	 iDCImyipYno4Rly90bDskUh/kcxekK0lkSsEiPHA2anN6unqQm7gUfnrdUENJHUVHG28A
	 Mozzrv86PsJ3VjjnIyDAg5Rmt5WCrCj2sY+MyQ9u41KNVoISVdTWjH7Brzqkq+2huDUy9
	 U5d3uQS/VnvldA1fyIv5rhPo5LJV2rhlCnGD4lEKBerkPwKT618R3TcxWa4QkutV/m1v2
	 spGgnpQmKVbx65b6i6U1h8ro5Q0lWwHJDAhZ1arKPARducKDWcvUts8+h+6Aw2ZneoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=HMkXCPUL;
	arc=none smtp.remote-ip=80.241.56.151
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A17CB606A322
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 09:05:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A17CB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=HMkXCPUL
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jg7y35KYkz8vS8;
	Thu, 03 Dec 2026 10:05:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796288731;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=CYV5X+dXQfTJuS9zPzK/2k5MwWljf32ZlrcjuBqgRrw=;
	b=HMkXCPULvBNX1uHdISICwHyrwgEdmLFsj4/6jVJ40d2oQis2iNxOEoQnz38HhBnNmtE9a5
	sENbAKVD3+R+yrn3YnOjbuE8N5BXgQ5C3Sn8ykdk410GDeRa1IAo7icgM/R00VnvmQYUrL
	9l/zJxbqbPEOE3SKLiEuyHSkXnMg4ZXnYuG9+ErKgcNYloiLPpUcgyIf7LtaxB42EH/nxc
	M4XlIjFirScd9AZEAL6ZFy3SIlHPfUhCuTGqpcSpZJagOYAAbtNHABLXyHfe8gHLeZYvQd
	uiX5s7RoWg2xETDcDTFWv+uUQGf9IzOek4uBdEA9rtFNXkxK1/FSJpnPUXXPhA==
Message-ID: <b066c56a422f3a5bd234d36c2776b84247f9c635.camel@mailbox.org>
Subject: Recommendations for my first C-Patch
From: Manuel Ebner <manuelebner@mailbox.org>
To: linux-sound@vger.kernel.org, alsa-devel@alsa-project.org, 
	linux-kernel-mentees@lists.linux.dev, "<linux-newbie@vger.kernel.org>"
	 <kernelnewbies@kernelnewbies.org>
Date: Thu, 03 Dec 2026 10:05:28 +0100
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MBO-RS-ID: 689ae15e2c2d1273b82
X-MBO-RS-META: 368zsoon1g5wmw1e37utsip4ajemc7q5

Hi,

I have gotten a couple patches applied. Mostly in Doc/ and in comments.
I think it's time for me to step up to functional changes. I would prefer
something in the sound subsystem. Any recommendations? Issues to fix or
documentation to read.

Thanks
 Manuel
