Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798071456;
	b=wDlkiGtIVCfZb7owiyMwylUrlEwWHHc3MrUVJHn2v8SaX/5fS1VWX2A5gojwP7zMebSh
	 A9kXJZj2MnLctAMuiM08qUtUQsNoD2OIt15M2euSBg6aL7zU/skU8a5lWyTUbYBItBTVN
	 m3I+wDRurhdx8f7WGPdnml6fSYBSV25KtAcRyt3Uch5AR2Lijxh5c07fsGEHv+wgSckSj
	 USbFQv5Uaw0Ppn7agjciURuvqXkxUdEJWdhLCr79PbCXfluVpTIExKFVP6uiIMy4R5Xu9
	 nQNEiXI7ITmi6/xT6nyRzJatRLqOhpCe9JfGhl1giL9o4RjCK+XvsTzNXkSdWwj+U3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798071456;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=vkcVi7VjeksJA5qYo98xw9jV4PdBRDOvQBQNfRAbtOw=;
	b=5dfVs6pYByQ58xVwW/2WXgvnYoWx3RGhqWJvJqMmSpZOjSQ1K7UrJSXRvHLmx4HzSsT5
	 iUx2bKE6Wksdqy0oFAMWzEyQ+yDx/vDrE8dQ7xWNqeNtVxLiJZPRwhtpS+y1x+1M7t1Ss
	 hD/qIS4DTf/CwwwYUDLjUUnAPojouREo1C1PMe4uGpG5TtENrbmbcurn/hCkdv+ZxDi2X
	 3Bt3ZcUWd/XL5klcQMKu4OGD/LHw8va8QJzZy6xQD5svEVKZm11Qhj+IVfNCVQR8Lg7bv
	 X2sHOJ8/JlmXnIAKIq/B2NGUsK8NcaKhHqebMgMHmIU6CUp4gtf8cF1dvQsjMf3W7iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Fqb2Nb3m;
	arc=none smtp.remote-ip=203.205.221.153
Received: from out203-205-221-153.mail.qq.com (out203-205-221-153.mail.qq.com [203.205.221.153])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03761606A31A;
	Thu, 24 Dec 2026 00:17:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03761606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Fqb2Nb3m
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798071451; bh=vkcVi7VjeksJA5qYo98xw9jV4PdBRDOvQBQNfRAbtOw=;
	h=From:To:Cc:Subject:Date;
	b=Fqb2Nb3mBnNAm1NIYXWRljJtoo7/1e1ohdX7LLeZZPtspFJPlyBwmYaX+z3ON/dTo
	 KPtXqlbAzaI1WsFX6F4MRshfg0sqQ9STVzEHd6mjRX4vp0j0GDCtShyR58VCupZytm
	 p2G9wWyG4RO5fiHdR1XI3LPsrIV4Z1nPc3xq3M3c=
Received: from martis.localdomain ([101.7.148.253])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id 458B8A9C; Thu, 24 Dec 2026 08:17:24 +0800
X-QQ-mid: xmsmtpt1798071444tyo999rlc
Message-ID: <tencent_EAFD2FC856A3D439BE24B96211C643195305@qq.com>
X-QQ-XMAILINFO: MllZffuBkEb5F5Bz2MWsMS9Z87+I0ocmOXPelRlj2sW8hZCyugL3/vAwXA+yrX
	 OBVqcFW2Yn5pQ9UlEzYied2/z49w//h2qqEekRu3NEet36hf/zrjaMqzy4faEXtHO3UuBaRkJ8L4
	 Hn82UeWT+G2ft/iobX2wYKbKA7XkQO2Cm6M4sY1gxi34MptJV2bvGT8v8uB1oZhIA7W3ZTQgGV+2
	 Scj9MxlSW0dMwzSnZin/ob0/DNke0Ugqgavat5giD2CRRaHqxwkFaxrtL0SSjumCbP2wTXwbw6i2
	 AtXBacmIGLaGPrIBvSXL3h+xKtHw6I4t0uVXwoEIXGJAoa006vuUFDUw3vhgy2HR6E840r6279j5
	 1+2cvhQOg2Ak3HeNUcmKLKF+cJejxbSiIltMzKeXFuqpF9SaDIUFBOdJH86qrpbCJs31yMn6d36U
	 9+tkq4Q70lG4thpSlp1e3cbBHZFIlWHc9DcSD64iAWtSrpp5lZ6YTsY1XBhsXPCP3b/xmKTgAvft
	 aaIDcQqpuIz6sf9yVTh/Qm4pc4s9Ko2kFyPEoOZEeuNbhcsp5P89O8jO5YXly5vFm5xEXJgzE+6B
	 x/QiWDMoT0SUQezcssJotXXhO85IbvHdNSIj5CJIaKNoRDhK4FwM+nUTCFUN59gFZhkLxKFIq5M2
	 zvpGCacH6OlBcsMOIWsFLsyaLdtZeghOJIWNa9Ne8Pesn/rzNQ6fxsxX7Pd594qihs76/pJbqlUY
	 l7rV8tOI3uxEUusCTfvxZygATKFUsa3zHxVUFPD6rZgW8mlw2XLK0fMJjYNZhlTsJFNKkRzdySG5
	 PuaVidiD3BS+lUvGJ3pcPZt51iKtC/6eGH8X2QAYQzuc4IcBrIIiwbkBiRXHh/MnbyAcFBQm/x5M
	 3G96vZXT/u+856WcLaQN6xhHNMWAf1yrvziIbeJHQQI/WSMZAwTtNLZ+4+KgIPtKQb0oRgQ+8hiw
	 U4yowEF8222qURtH9mOmNpRSOWseJDBUGNUTYDCyllttSSL+YBZwvjeFnpelx6E7RG0+bVDn/RbE
	 VptyZWQ9o/FU7KsTazW3QBatwljbo1rcku2GhKvpq16W7zqQ5VRE/AOhUaT6M=
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
From: G1en-114 <1328216639@qq.com>
To: tiwai@suse.com
Cc: perex@perex.cz,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ALSA: usb-audio: Add sample rate quirk for XIBERIA T10
Date: Wed, 23 Dec 2026 19:17:22 -0500
X-OQ-MSGID: <20261224001722.43201-1-1328216639@qq.com>
X-Mailer: git-send-email 2.56.1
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

The XIBERIA T10 USB headset (36f9:d003) advertises a sampling frequency
control on its streaming endpoints, but it does not support reading the
rate back. Every time the device is probed, the kernel logs:

  usb 1-1: 1:1: cannot get freq at ep 0x83
  usb 1-1: 1:2: cannot get freq at ep 0x83
  usb 1-1: 2:1: cannot get freq at ep 0x3

Add QUIRK_FLAG_GET_SAMPLE_RATE to skip the readback.

The issue was located and the fix prepared with the help of an AI tool.
I reviewed the change and tested the flag on the device through the
quirk_flags module parameter: the messages are gone and the headset is
still detected and can record.

Signed-off-by: G1en-114 <1328216639@qq.com>
---
 sound/usb/quirks.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
index c6dbe54..352d9e9 100644
--- a/sound/usb/quirks.c
+++ b/sound/usb/quirks.c
@@ -2889,6 +2889,8 @@ static const struct usb_audio_quirk_flags_table quirk_flags_table[] = {
 		   QUIRK_FLAG_GET_SAMPLE_RATE | QUIRK_FLAG_IFACE_DELAY),
 	DEVICE_FLG(0x36f9, 0xc009, /* XIBERIA K03S */
 		   QUIRK_FLAG_FORCE_IFACE_RESET | QUIRK_FLAG_IFACE_DELAY),
+	DEVICE_FLG(0x36f9, 0xd003, /* XIBERIA T10 */
+		   QUIRK_FLAG_GET_SAMPLE_RATE),
 	DEVICE_FLG(0x3703, 0x2000, /* NUX NAI-24 */
 		   QUIRK_FLAG_SWAP_RATES),
 	DEVICE_FLG(0x3c20, 0x3d21, /* AB13X USB Audio */
-- 
2.56.1

