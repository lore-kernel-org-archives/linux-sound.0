Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.29
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795957507;
	b=QSGzjlqF/t35z7vfREWDuklWYZaKwjpjCs96/f+Wghc7t6P9R70wjoh4a6KpSwcmiT3Q
	 +P/loib0jbvpdnMx2pjIzfhqvwOVDak3G4Gy5EYKUE1eEs/0UPbctxoz15enE3D60kzve
	 B0mVpZxGYQDbN5kxHANeA0dK0EY0fKuYA67cgL3Buhk7Xg/xhqbGv6PEa8YXlGHpdksqU
	 YRoIT+yZfO8UkUnna/wrcPKEZMZ/tUn0eFRwY5FRrgzT1RYlswdLFm2dw1ku1DXi/+inC
	 V6S2yZug599ArJ5BNl9WBXMXYqnbJAb8MPwt+Q+g/Am7jXuzYj18TrlCNLwcn1EPmUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795957507;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=vO5sxMHXkpWZ+NDbT67OnigJJEsH8w+BUOoJam1HyrA=;
	b=VgdG/QPKipkjZo294+DCVHm7Xb9Wio8NEs948y88geXlmsO5I91dS/R7/saOkQ76Bcpf
	 ifbYR9tXBjV9IubZ7rG+z9Wr+22cgxhd5bH4xLWquoBGwRiL92LQOjd77aHbCVYfq7q9V
	 ZBMlzsC3RAR34aJz8+NV6Xto1gqHKEgVbgCysvBl0ge80eEeoPUj83cxxqjHcA/S5qLzZ
	 DB3SmAfW89gzF1G2l/j+uLc2nrZLwFdPHyKMJABqRv0d8MIkASzvHUoLfQgTy7rH9aYQd
	 TrN9VCuGH9meL01Cn25mZtoU5OsKPA4byVnvsfJr+OhkbdGcJuR6dq1GeYXHdbMdYJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=RivSASf2;
	arc=none smtp.remote-ip=109.224.244.29
Received: from mail-24429.protonmail.ch (mail-24429.protonmail.ch [109.224.244.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A9D5606A31C
	for <linux-sound@vger.kernel.org>; Sun, 29 Nov 2026 13:05:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A9D5606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=RivSASf2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1795957504; x=1796216704;
	bh=vO5sxMHXkpWZ+NDbT67OnigJJEsH8w+BUOoJam1HyrA=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=RivSASf29fmPYa9Gqd/v8jrp/IEnjur4WxemrQDYRjrALGFRTHBg7cTqVPs8VodB1
	 mqmz/c46Re8lJhCPDoTtFH/2qhwbEc5v1rUaE+D54cdkBNPPmddCAk+L4z0WQsYHt0
	 8qQhbyK8RTk99ZH16xIMdYJiuB2l8BtrzKbr+VfuNdTuW+zPdAR0R3vn1WdZZzB6dO
	 mxQRUzutm+mLwMWjDiPDkDJHuZv21zqKvSzMpfVETISTCa+oEwmd795+CBHITC4Tgx
	 XlNnW5qxG39erhUaUt0ZsTHH4szOzaKIXexs1HVHMCrlyMRECL6CB+FThz+56PKeJ/
	 z/ca75+ivMpwQ==
Date: Sun, 29 Nov 2026 13:04:59 +0000
To: "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>
From: =?utf-8?Q?Mustafa_=C4=B0nce?= <meince@protonmail.com>
Cc: "tiwai@suse.com" <tiwai@suse.com>, "perex@perex.cz" <perex@perex.cz>
Subject: ALC269VB headphone microphone on TRRS jack input not detected, SSID 152d:1515 (Casper Excalibur G870)
Message-ID: <ZrxeTJH0k8cZ5NMQeW20xUUHQRZHCle7roDW-Op72d58zRL_WgxSL5pHMtI6lXwWDGnv8OFzqLJEgneIDUorTC0PFnYfnCGDUg-ecofVehg=@protonmail.com>
Feedback-ID: 198781087:user:proton
X-Pm-Message-ID: b5a662e549d0fa7eb2d825ba52028ddfc900ae8c
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi,

I have a Casper Excalibur G870 laptop=C2=A0(subsystem ID 0x152d1515, codec =
ALC269VB).=C2=A0The headset microphone on the TRRS jack input works on Wind=
ows but is not detected on Linux.

Before any change, the BIOS reports pin 0x19 as=C2=A00x411111f0=C2=A0(speak=
er, ext rear, NO_PRESENCE), and pins 0x18 and 0x1a also report as speakers.=
 The driver only finds the internal mic on 0x12.

I tested the existing ALC2XX_FIXUP_HEADSET_MIC fixup by adding one line for=
 0x152d/0x1515 in alc269.c. A 4-pole headset that works on my other devices=
 was plugged in during all the tests. With that change:

-   dmesg output shows "picked fixup for PCI SSID 152d:1515" and "Headset M=
ic=3D0x19"
-   Pin-ctls on 0x19 is IN VREF_80
-   COEF 0x45 reads 0x0000 after boot, and writing 0x5000 by hand reads bac=
k 0x0000
-   Pin sense on 0x19 reads 0x00000000 with the headset inserted

This doesn't fix the problem for now.=C2=A0Could you tell me whether this c=
odec variant needs a different pin default or COEF setting for the TRRS jac=
k, and whether the COEF 0x45 write is expected to persist on this board?

dmesg (filtered to HDA, captured at boot with the headset inserted): https:=
//gist.github.com/feusx/5be7a2bd25087ae0434b39dcb5bc0c17
After quirk, tested on mainline 7.4.0-rc4 (commit 9437ee8b6cf6):=C2=A0https=
://gist.github.com/feusx/d29a80189e2f070f6211c7884d55d5c2

Before quirk, tested on lts kernel 6.18.65-1:=C2=A0https://gist.github.com/=
feusx/3e154e2d41c9fb076db3e97001ccef33

Thanks,
Mustafa Ince
