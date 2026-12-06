Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796563518;
	b=vJx6a9BqsoZuRisqTbHVvcyxPth/piRnV109iRSiEVISxGzb2ly60j+NAzL/xsr9I+Qk
	 EbQ2zexgUZu63TZz+OcydjEtO70ip7nbe0iCMzArMH8fHqSZb7RLSvoj1BNBWgtDEwKgR
	 Eii1l3kfdIrxBVPCmJ+LxmVhwTqT3mX9aZbyt/cARHY+FQUtO0XVhkC1aR8CgZdhU/HNo
	 HC3XA9iydnAvXlI6zReGEQ1/SBJFTspCqWLqNhyMlY/36dj4gVAzLBgY5EiCnb0GvGlRS
	 qH6Ax5Gw5P4jC1Mt4z4beL6s5MGWxVHYqBUrLvOHwlHKfOf/PE0RFfwHANlEK4d5cqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796563518;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Spam-Flag:
	 X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=2k/jJ76nW4qqAK2f5LQFis/imIdHwAwLnM7VIMutRhA=;
	b=a4Fqd2wiUWWxaoGzQLLs5i4Kx2P18K8PNPBSsCJ+dTJQ1r81G0mB44VHx8n279Iy+/54
	 1dF2tFi8h9fYUdZ1q4DfZLVGRmbRh34AnWJs5DdCDWJnX9TJpouH14HehvXf8g0Z5lEYs
	 q7pkb070r7sAMq2TxtDyXEqbnS3j3WDWDJ2GeOf4JLRONbxvcmYhsoRCvTviYp8I2LwV8
	 78qsAd5T4Orex32Q1rl+aF228p8GUYP4/YT55UOrqfTrA5zUgWhFBaGFzmStX7Jw72Ytk
	 6Y2RdNtq9DzUUxUf2FRBL1PEf0I+mH54UmpU95WOnK+oagZIlh1QRkJDxZ5xWg2/Z3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=UpAw9P6g;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=34uDW0PH;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=UpAw9P6g;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=34uDW0PH;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A975E606A31F
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 13:25:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A975E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=UpAw9P6g;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=34uDW0PH;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=UpAw9P6g;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=34uDW0PH
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id E11302018C;
	Sun,  6 Dec 2026 13:25:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796563515; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=2k/jJ76nW4qqAK2f5LQFis/imIdHwAwLnM7VIMutRhA=;
	b=UpAw9P6g3KRqlgj1KA2oCITk9rvuzp5nuiGMV7C8cJBJeT4Bdf6d9WAO5HUtkfBA+tH02U
	DN1CVAhgwtcEZ+Wq/11dtOw9gdHqqMOIiBLt8wEZSdlrzqC5UYMep1FY6oL0lS5fu9UvYB
	oBNU2AHSXW/ErDREQzK4Rln4+kA4JX8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796563515;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=2k/jJ76nW4qqAK2f5LQFis/imIdHwAwLnM7VIMutRhA=;
	b=34uDW0PHZA7ZPAKPbIW6VEAgu2xpPtE5cxhZBLbzuaQSfkqeYSVkx0aBTKe+j267BmBOUr
	e+ko9McGbGBwwVCg==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796563515; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=2k/jJ76nW4qqAK2f5LQFis/imIdHwAwLnM7VIMutRhA=;
	b=UpAw9P6g3KRqlgj1KA2oCITk9rvuzp5nuiGMV7C8cJBJeT4Bdf6d9WAO5HUtkfBA+tH02U
	DN1CVAhgwtcEZ+Wq/11dtOw9gdHqqMOIiBLt8wEZSdlrzqC5UYMep1FY6oL0lS5fu9UvYB
	oBNU2AHSXW/ErDREQzK4Rln4+kA4JX8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796563515;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=2k/jJ76nW4qqAK2f5LQFis/imIdHwAwLnM7VIMutRhA=;
	b=34uDW0PHZA7ZPAKPbIW6VEAgu2xpPtE5cxhZBLbzuaQSfkqeYSVkx0aBTKe+j267BmBOUr
	e+ko9McGbGBwwVCg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 75E931352B;
	Sun,  6 Dec 2026 13:25:15 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id PGhYEjtiFWuXBQAAD6G6ig
	(envelope-from <tiwai@suse.de>); Sun, 06 Dec 2026 13:25:15 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH 0/5] ALSA: pcm: oss: Further hardening
Date: Sun,  6 Dec 2026 14:25:03 +0100
Message-ID: <20261206132511.2045464-1-tiwai@suse.de>
X-Mailer: git-send-email 2.53.0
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
X-Spam-Flag: NO
X-Spam-Level: 
X-Spamd-Result: default: False [-11.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-0.994];
	MIME_GOOD(-0.10)[text/plain];
	RCPT_COUNT_ONE(0.00)[1];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	FROM_EQ_ENVFROM(0.00)[];
	TO_DN_NONE(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_TLS_ALL(0.00)[]
X-Spam-Score: -11.80

Here are a few more fixes to harden PCM OSS layer, especially about
the handling of mmaps.


Takashi

===

Takashi Iwai (5):
  ALSA: pcm: oss: Disallow multiple mmaps
  ALSA: pcm: oss: Rearrange sanity checks and VM_READ setup
  ALSA: pcm: oss: Change runtime->access properly on mmapping
  ALSA: pcm: oss: Fix races at preparing substreams
  ALSA: pcm: oss: Temporarily unlock during readv/writev calls

 sound/core/oss/pcm_oss.c | 214 +++++++++++++++++----------------------
 1 file changed, 95 insertions(+), 119 deletions(-)

-- 
2.53.0

