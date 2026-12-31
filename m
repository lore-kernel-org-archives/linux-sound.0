Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798760374;
	b=2gkc0uAVartIC+uV4IPN1XWZtbG6BL6Qn2bVXZ00bmJrOwJMTIqaiB56otslhXOEQQQD
	 ZeQ8QY5+ajL74ViUrDwsmzgmzW2mPLG6IVSJON96BxJUJNp5v8mibxPoeIeMMMBai6qNn
	 6AyJu9ccaCmfWA+xbbbqXDxMzVCh+4uPl+bTFSXoE69cp0efDo5/eAZCKviiceFkDF0li
	 fb/s6Lar7FdSv7xdGqJezxP08Yg95xQjbRL4jLMB4gCkpnsBo13HdkhcuCgdiPhRROhsz
	 UMxD+Puy9qbFQ0NXStAyXqRMxk4qdW2unkkwVTKkhE7lWZ3mrPrXCb/5mls8BLPC7kg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798760374;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=zh093mBGym8QNWlUB4DOU+9OV3IuBjsT0xvlQmdrYJw=;
	b=3kv6xAojM/T0L4xkY7WbllUwjauUYkmDqqk7IKli9vw5BNrnLFN/EvjU9sS1o1Ck0mNE
	 JLhwT8lDzGvobfZd5ifmvkEwME6Q7SqUalnWGn3oTncyHaMo+cYA1i1gS4JNg5ZDnMqBu
	 aqQNI0QJo+5Ovs3414uI/8FK/1Lua5LU9pKefRvy4F8WvjTHPXWD1p38AIqt5UG9ipDeA
	 QEJAVnO+7Rm9RlcjaH6kQhWDseJq7o1wxLrZhQr4cDfJ4G+vQxXavgk4/3owebEeoF9R4
	 sgI4mM5zhXuUNRHl6CSRS+SEXn/Af8pUdbXu0Y+3QC68ZHSuwibVny/cPzdirNqxDaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ozx5Cm6Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F9F0606A31F;
	Thu, 31 Dec 2026 23:39:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ozx5Cm6Y
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798760374;
	b=KoYNV8vmOiGkLD/Vgg9vvWAeQIfalkD2o4TSthWcCBOQDKDzD1uminEqooQuQv7o3RQN
	 hw0+UafocDDdwAxnqnLpT1mpzXXlIYXYaT0mRWQ9VeJdP2FzIycO42VADRk5kLIfs/hP/
	 m+yTt1mZNHG8qwTJrs+m7gR2LLi9MGhIlnwNf3KnLMsI3+keKnjkDPd3eyuxcupGBxZTO
	 x6ZRzCyOOxyYUcN8oh16ArxBiDCBek2yA8lY0IHRLpgTO3nggAhvxKKxU3GwSIRL7+Mes
	 4zQkwq3//sMHU5EIFbKS7hI3e/lK7Jn750W5V48/okZmOWlnt2QhwgMWeCcWXWf8Uow==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798760374;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=zh093mBGym8QNWlUB4DOU+9OV3IuBjsT0xvlQmdrYJw=;
	b=vnGKb+Yeqd4Wap4JGxqFuwDyJ/3hqXpWq2eOZoj3pUeETZwmV+1T0ITnYRhIELpsRft6
	 GWvRxAxhYlmOPe6pyGloJwe024rwjPCPVTNc0wqPGptJY6B+NQ39rCcUmmPJQy3tv0HqU
	 iWFU95Zbwbkg2lHf/TOc2A0kqFYAoWt/Y+diZyy3/dm91yR87tn7bjyQm87MIakESKgWV
	 No9vgMNdCE+/bc+O59HWLU7xbD2zXtilMQ7NGbRLD0X/3M/0eVVMorhdDGdytygUC2knA
	 RQbS1xguaZwRemUmPv+MMxMRwMcTfmNDXcWKZJsBmWLD/7f2mFH6Ro2FWNNuk1rX5Ng==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DEA141F000C4;
	Thu, 31 Dec 2026 23:39:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798760374;
	bh=zh093mBGym8QNWlUB4DOU+9OV3IuBjsT0xvlQmdrYJw=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=ozx5Cm6YaWpRllzcLwTO95UsS5eT7y0qM4OMIU4OhJ5qSrNu/txmczfWW9QZSQ0BI
	 HJfRCv0+Qblb1SH1YlT3SsQDWEp9EVnfZEkKBNDMQG+jbCK4Rv2qyuH2kyfOJn2m+x
	 pzZJzIhNBPmJcQo4zpBR2PhMEeKTOVThm8mO7WbqXkQOrU11PnC2oXmoX50/kcUmMY
	 gsCJW57qX3aMNPDRtFYRTjnhKS7I+YyV7Pb2P4FxAwpNnPLiXWdRR5h+EfavaMNzNZ
	 MWAQNm2HUxnrG3GB7TonKkhuQ4TvoqHF54W9A9A6OfAKC/GxMXoMPkwifMMVavUEJf
	 Y4eQDa4m2TKHA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3BABF54F23;
	Thu, 31 Dec 2026 23:39:33 +0000 (UTC)
From: Aaron Kling via B4 Relay <devnull+webgeek1234.gmail.com@kernel.org>
Subject: [PATCH v2 0/6] ASoC: codecs: aw88166: fixes and cleanup
Date: Thu, 31 Dec 2026 17:39:26 -0600
Message-Id: <20261231-aw88166-cleanup-v2-0-b968f5d8a411@gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/3XNTQ6DIBBA4auQWUvDEKHUlfdoXCCOOol/gda2M
 dy9qftu3+J7BySKTAkqcUCknROvC1RCFwLC6JeBJHdQCdBKW3XTRvqXc2itDBP55bnJzngssSV
 r0EMhYIvU8/sU700hYOT0WOPnHOz4q/+tHaWSiP21DK3pSbt6mD1Pl7DO0OScvym2GhWuAAAA
X-Change-ID: 20260925-aw88166-cleanup-d5a141be651a
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Weidong Wang <wangweidong.a@awinic.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Val Packett <val@packett.cool>, Aaron Kling <webgeek1234@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798760372; l=1390;
 i=webgeek1234@gmail.com; s=20250217; h=from:subject:message-id;
 bh=mNy6742D8alhtD7ODxLD6w9JiWOhVEXMhq49ePtrvVI=;
 b=k9mXmOd+TBwUmuJJLzHSW2hj82YLs6RFjYOBBUOrFAyfYe7lst4fs700k1cw/QaGWdxoqO0Aw
 VrfL7vQfGt8ChPz9uT5q9wNPs0hkuxNfuCEsZWi9G6HEdfcZGLb2Lp4
X-Developer-Key: i=webgeek1234@gmail.com; a=ed25519;
 pk=TQwd6q26txw7bkK7B8qtI/kcAohZc7bHHGSD7domdrU=
X-Endpoint-Received: by B4 Relay for webgeek1234@gmail.com/20250217 with
 auth_id=342
X-Original-From: Aaron Kling <webgeek1234@gmail.com>
Reply-To: webgeek1234@gmail.com

The driver was merged in a very downstream-centric manner. This series
copies the changes from Val Packetts series [0] cleaning up the aw88261
driver. This makes the driver notably more usable on the AYN and Retroid
Pocket QCS8550 devices, as well as the AYN Odin 3.

[0] https://lore.kernel.org/linux-sound/20260529200550.529719-1-val@packett.cool/

---
Changes in v2:
- Add based-on tags to all patches, to establish existing use of these
  changes in another driver.
- Add more details to the commit message for patch 5
- Rename playback volume control in patch 6
- Link to v1: https://lore.kernel.org/r/20260925-aw88166-cleanup-v1-0-11f74cb5fe28@gmail.com

---
Aaron Kling (6):
      ASoC: codecs: aw88166: support changing sample rate and bit width
      ASoC: codecs: aw88166: add TDM support
      ASoC: codecs: aw88166: reduce log spam
      ASoC: codecs: aw88166: remove fade in/out on start/stop
      ASoC: codecs: aw88166: remove async start
      ASoC: codecs: aw88166: make volume control usable

 sound/soc/codecs/aw88166.c | 592 +++++++++++++++++++++++++--------------------
 sound/soc/codecs/aw88166.h | 180 +++++++++++++-
 2 files changed, 501 insertions(+), 271 deletions(-)
---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20260925-aw88166-cleanup-d5a141be651a

Best regards,
-- 
Aaron Kling <webgeek1234@gmail.com>


