Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=141.138.169.48
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795964244;
	b=JoudD+UlKNXoY2gkBxap/PZENhlxz3Ax4s6L2dYQxas4IP7g6Sy4dAHK9eyj8t80llAE
	 S7G+Xltng9OaApPA0EIhPYTZ2F4VFlh5Lk85EWwy3PpEu/PoClOmuteko5sP+7jH1IQgd
	 rYleoBc58b3ty/+mywEcx88kncmgna4F9+226L1VgSVzBZIYzYxPWMkvCwVf6VchmQgFm
	 BxO/z6hm9tebwIAzTDMzvvZrxykg1doC6QScMt3hkl3fSpwcHF9Ge9YUc6LeDGZuidcOa
	 0eM4EdhhUGSJbrdcdeLlhSF0O0IAHxYlR6fX84y2Pvug4FtEPBJxMCNnlUG2gVspoug==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795964244;
	h=DMARC-Filter:DKIM-Signature:X-Halon-ID:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Content-Language:To:Cc:From:Subject:
	 Content-Type:Content-Transfer-Encoding:X-Antivirus-Scanner;
	bh=H9ud1p+sxXCFJf0q+flzG3SOKO2+9039mZOAH9mZMdI=;
	b=cOe52icUd5Y3M8lk5Ss7+8qh4NOsu4LAxhFba04VVWVFvVo8jsWczEc32tftGdVBrVjT
	 HadufHXzyJ9xC2AEe5YnSN/1BKjA3mMWwf88w2c+E7JPSwWM5iZM8OdHcw4iuV7bFC6tn
	 C31DN2NqPsdccPgemQmOqCariYKJBBNL6xKaMQvJsS5bNtXA8dfY9BZrID1wkutqmWA4Y
	 DOsBQ4FFsS3Jy/pFN33kL83V9HoiospCBR5zerD/D7d8oXiZaRKUc2NqfQDe2HzHmQn9S
	 0H/VTygxZA33Zxp3wC86bn4y2itiOEd4Max90V5kZKkGO0mujXw7hnQiy7Ra8kj1ORg==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	dmarc=pass header.from=halserug.nl;
	spf=pass smtp.mailfrom=halserug.nl;
	dkim=pass header.d=halserug.nl header.i=@halserug.nl header.a=rsa-sha256 header.s=whs1 header.b=QTrjZlhC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=141.138.169.48
Received: from mailfilter06-out31.webhostingserver.nl (mailfilter06-out31.webhostingserver.nl [141.138.169.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A395606A31C
	for <linux-sound@vger.kernel.org>; Sun, 29 Nov 2026 14:57:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A395606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=halserug.nl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=halserug.nl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=halserug.nl header.i=@halserug.nl header.a=rsa-sha256 header.s=whs1 header.b=QTrjZlhC
ARC-Seal: i=2; a=rsa-sha256; t=1795964234; cv=pass;
	d=webhostingserver.nl; s=whsarc1;
	b=QPwcmYXKp4qtSStLZvBEuHceFY6n1BgM6I0xsk2PR6lN2Ub8h7/zXInsTbfIuQTG29TUhMcXpZmci
	 ilgHXUlzpPss3htjJajb+Kle2uLk7JCnKUrNgXvE6sUvfDLe7uDRZ1/xWHR5fZuzyDsgIp6v277lIL
	 FskuWj5dXO/2fTJoAn4bx5LtN5D/ouHzKN+wH9sli7wSEheG2yh3uGYd7vvtjk6UdI0C1g2Ao6+OAq
	 CjftLTYTtpawGf2qeWPgiP1IYowyg5Io4wJ3YQdoNVN9XeTve0oYoThSrea0BwEocMEzIYQ88VL0Cr
	 ggwBGDCXgxSg5byg/YnMqn5Fbn/26vQ==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
	d=webhostingserver.nl; s=whsarc1;
	h=content-transfer-encoding:content-type:subject:from:cc:to:mime-version:date:
	 message-id:dkim-signature:from;
	bh=H9ud1p+sxXCFJf0q+flzG3SOKO2+9039mZOAH9mZMdI=;
	b=R//nBvxBMH+GmEQyyzmB2ImMHQPwnNqqbLrlHLW7RrxH2opp2hpw+7qYFXHDdbuuDdOMTszMrsDSd
	 wMuk0JXzQDwDvJVMm5C/yQKDZ+oeL/bZVQLKVSTvPg8vOGsBmoFoZrCovc+zrq2sRXkxYCawfKnJLD
	 Sx40JHIaAOuHjaFpsCKu3v3aZT8C+4sOIxDFxXpQ9Niqs7Tf7DKOIkRpqD+Nt4+4yC8CazgKfVzKI+
	 1h9WXlRRTV6/qRIEcU+Qb4rSLmZYfNKws/GEoZIITfzOyIyWe1VOIyMCXGYireyfBuS1dOy9UXmr9o
	 TwDCLV3RyHDGk+TClAnqkeGDl2UV5bQ==
ARC-Authentication-Results: i=2; mailfilter06.webhostingserver.nl;
	spf=pass smtp.mailfrom=halserug.nl smtp.remote-ip=141.138.169.246;
	dmarc=pass header.from=halserug.nl;
	arc=pass header.oldest-pass=0;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=halserug.nl; s=whs1;
	h=content-transfer-encoding:content-type:subject:from:cc:to:mime-version:date:
	 message-id:from;
	bh=H9ud1p+sxXCFJf0q+flzG3SOKO2+9039mZOAH9mZMdI=;
	b=QTrjZlhCB/jimgELdsSK7MGG6wt/cxc1QfcSIhFPMRhWeHLxunWCjWA4YFiczJXmuUuOIMVmdcqrr
	 XsJSVVOAEv5yEejfzUptzrwyQxhTAh17+fhXQmhiFuHox8/E1ydHSlFX9aCKy1XlA8+XBZB4lgcf4G
	 ONfjZVnDZKyu3GbyA2n6kImfi4A/ig3wZUQgNbsZEmEuLtDwiwUFIN56RgbsIeff29aC55cwg/Bk+2
	 7cp5bw15Ptwb7Q6SA4iPmZmqSnxws2VwfP8QgAe2j/zlsdfeo3Av/81l4+YPMXS2YuNhh/d3iw79vs
	 ieD32FVGJ7ld9P6DaipAtIq1ECvBnKA==
X-Halon-ID: 2884e8a1-ec05-11f1-aaec-001a4a4cb958
Received: from s242.webhostingserver.nl (s242.webhostingserver.nl [141.138.169.246])
	by mailfilter06.webhostingserver.nl (Halon) with ESMTPSA
	id 2884e8a1-ec05-11f1-aaec-001a4a4cb958;
	Sun, 29 Nov 2026 15:57:12 +0100 (CET)
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=webhostingserver.nl; s=whsarc1; t=1795964232;
	 b=ATLnuYMZs97bEFVXsgJjRA8GnIJ2MJ9BKFUzcbKwyXWydKbEigTrJyyfNF/7DQEYY9bFd2gfUN
	  REzUqKGYQo5vsaDkYAmOOwxQ/ltFDnPoIwfN4uS3NbtrcMCJ/cGA8X6+f3Ehj1NdrJiPaLOXH5
	  PbwHwPQLf/B3ecXxbQUeTp3mXZjsY0a7oFxSkreMOXfGOUM/r9m7llAcFnrPjDV5YuHr/i5/zj
	  TA4uPIVvqhmV7CkQ8YECc69eUnkHtb5DDb4JREP2BdifN7LYzqAb+CnuKlsrW321e2r0qal3h8
	  KElZWNfoa/D/EiOkYI/BHh/VBPravLRIQJkUa6Veotet9Q==;
ARC-Authentication-Results: i=1; webhostingserver.nl; smtp.remote-ip=2001:4c3c:840f:e300:74ba:49a0:428f:bf11;
	iprev=pass (host-aqo7femyx2yedspze.pd.heng-w1d1-a.v6.dfn.nl) smtp.remote-ip=2001:4c3c:840f:e300:74ba:49a0:428f:bf11;
	auth=pass (PLAIN) smtp.auth=gelukkig@halserug.nl;
	spf=softfail smtp.mailfrom=halserug.nl;
	dmarc=skipped header.from=halserug.nl;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=webhostingserver.nl; s=whsarc1; t=1795964232;
	bh=KVFChaGuFufUsInB9QEyzxRWrPr8kyOPurYg+3AT39w=;
	h=Content-Transfer-Encoding:Content-Type:Subject:From:Cc:To:MIME-Version:Date:
	  Message-ID;
	b=si7LZoV4/f8llk72ZXDkuUnvUzm3WnOg/RkR9E0NTqW+mZv73PZIFBz2MXd/aaJLeDahtgvhEf
	  9/k+qtpZDcSj9hJqfAAnBRg8tNZKpKfIpP8Bf0OzT0+i+g8Y7C5WeHrtYOQpjAg/wA57s4Foj5
	  1zwkbXK0HG83YzotNcFNBiGjAfOJdQHfpLjeE0JOh+X+qUliQb+ox9F/Jo+XtRZUCEMHTNuo/q
	  qHUTOAotZ/2Lm1VVWEGP+KyPjsnIVhAJyhy/WDIVDIXsrYpcI65WLOWSdEQAzbSQJMDrynNMDf
	  plkxbhqfdQSG8TMyrebUZwq2EtBDFufsPVlb7j5FFpoR9Q==;
Authentication-Results: webhostingserver.nl;
	iprev=pass (host-aqo7femyx2yedspze.pd.heng-w1d1-a.v6.dfn.nl) smtp.remote-ip=2001:4c3c:840f:e300:74ba:49a0:428f:bf11;
	auth=pass (PLAIN) smtp.auth=gelukkig@halserug.nl;
	spf=softfail smtp.mailfrom=halserug.nl;
	dmarc=skipped header.from=halserug.nl;
	arc=none
Received: from host-aqo7femyx2yedspze.pd.heng-w1d1-a.v6.dfn.nl ([2001:4c3c:840f:e300:74ba:49a0:428f:bf11] helo=smtp)
	by s242.webhostingserver.nl with esmtpa (Exim 4.100.2)
	(envelope-from <gelukkig@halserug.nl>)
	id 1xXgL2-0000000Chva-135G;
	Sun, 29 Nov 2026 15:57:12 +0100
Message-ID: <e1c20999-1904-4964-a5c5-6055205aea10@halserug.nl>
Date: Sun, 29 Nov 2026 15:49:34 +0100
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
Content-Language: en-US
To: linux-sound@vger.kernel.org
Cc: broonie@kernel.org, perex@perex.cz, tiwai@suse.com,
 Vijendar.Mukunda@amd.com, Syed.SabaKareem@amd.com,
 Casper Brokerhof <radartoren@icloud.com>
From: Felicia <gelukkig@halserug.nl>
Subject: [PATCH] ASoC: amd: yc: Add DMI quirk for HP 255R 15.6 inch G10
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Antivirus-Scanner: Clean mail though you should still use an Antivirus

 From ace786b2b47074b88a42fbaeb01c7c839e85b06c Mon Sep 17 00:00:00 2001
From: Casper Brokerhof <radartoren@icloud.com>
Date: Sun, 29 Nov 2026 14:44:36 +0100
Subject: [PATCH] ASoC: amd: yc: Add DMI quirk for HP 255R 15.6 inch G10

Add DMI quirk for HP 255R 15.6 inch G10 (board 8D22) to enable
the internal DMIC.

Signed-off-by: Felicia Brokerhof <gelukkig@halserug.nl>
---
  sound/soc/amd/yc/acp6x-mach.c | 7 +++++++
  1 file changed, 7 insertions(+)

diff --git a/sound/soc/amd/yc/acp6x-mach.c b/sound/soc/amd/yc/acp6x-mach.c
index e7ca9d6..ee97bdd 100644
--- a/sound/soc/amd/yc/acp6x-mach.c
+++ b/sound/soc/amd/yc/acp6x-mach.c
@@ -66,6 +66,13 @@ static const struct dmi_system_id 
yc_acp_quirk_table[] = {
  			DMI_MATCH(DMI_PRODUCT_NAME, "HP Laptop 15-fc0xxx"),
  		}
  	},
+	{
+		.driver_data = &acp6x_card,
+		.matches = {
+			DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
+			DMI_MATCH(DMI_BOARD_NAME, "8D22"),
+		}
+	},
  	{
  		.driver_data = &acp6x_card,
  		.matches = {
-- 
2.43.0



