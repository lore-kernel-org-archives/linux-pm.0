Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.3.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000360;
	b=2ixbGp+sRDnupIEHO1vcIRV7y6QCtfqtfv5C4F79ymTMOwj6Cphy3UHSkeBohcPSwvi2
	 Q8QIHtf/qobEv01//VdsoAmY6QYT4iOi/b9jSVdxDSI2Yjp7PkwzF+znQT27ZHu520iEx
	 noHct2sKhMO9NBOEld9yIL4DjjHI1DlN6scs8i84Ew/1kSxgqCAPFt4gp4CzE1Yacchky
	 ldlM9BVY4lAMtuuGVda34BHyI4tTrskSR57PIjs/Zq8OTdT+gs1qGjPmrX7oSeU/1j1vW
	 Kie6Jywc9rS9yN+HM4X3LMu8kQ3R7242zfARkA3ZGNn2xJ44K5iROgvczCXsWky0XEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000360;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Organization:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Virus-Scanned;
	bh=dI0qrnMHEMdiOz2sSoPiOh2JzL8TamiSvd3fpRb7oIg=;
	b=uZHItapFiu+7p6yFE6WnB3KSsAl6luwVIbr0fgXcA+LjtgxMoNFObUFUT+1yHG4S4uR7
	 of+ECsljpxK8kCGkl1A7ia7MVYCL2q/5bpMY7N5EtP8kALGwlLkGRjdBaPHQad9btaB72
	 eFSeOb6a91Qs/JSAdiypuutLov0rmtjd5Pqor6D+AxLZQw28cNaC3XNzK2yDYsNxsKBMx
	 nChzg+aT9KXnlgMpnPB2bZHQxmPTFG+7xFXyE7jNuXgczwU4OEig0XbSKnTh/l9LkqO48
	 AKAUqYl7eT00NtGoOL9FeIW9z13KZWvt+JVBqOYtyAwjNw64aTNdhnTshOCHSWtCzqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ew.tq-group.com;
	spf=pass smtp.mailfrom=ew.tq-group.com;
	dkim=pass header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=NMe2L3pq;
	arc=none smtp.remote-ip=188.40.3.216
Received: from www537.your-server.de (www537.your-server.de [188.40.3.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6D9E606A31A;
	Fri, 11 Dec 2026 14:45:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6D9E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=NMe2L3pq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=ew.tq-group.com; s=default2602; h=Content-Type:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-ID:Content-Description;
	bh=dI0qrnMHEMdiOz2sSoPiOh2JzL8TamiSvd3fpRb7oIg=; b=NMe2L3pqac0OHL7ouOdpsYhIho
	MjSbL+37LJnEr+XevDATak6RayO7xx9wEMlbqHl+My+/Vn5g4Kfka26BgY1KXRA9oJup+awidt1T7
	Ww1zklgyX2d1QyyfXTJcX/+e0Kx8yU3j5uqntsC2Gs1pwasuHDPuLSSNPUFGKyMm8fSdvooe6eAZl
	3eKjK59IzsyPvYkrbLtFKXrLNSXbek6YTu+zwg1VKrwRYvl0l0+NAjsNToHCDjLj1CZReqTAEHgd9
	HoMqpvZ4ixoiUx9wHvdpGrbXI7U8AmBH+Oqsiw9TPFwCAgVElZa1gYX6sLgPUtIcs0GmfLDBweEbX
	tQHqAuug==;
Received: from sslproxy03.your-server.de ([88.198.220.132])
	by www537.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xc1sV-000JWd-1U;
	Fri, 11 Dec 2026 15:45:43 +0100
Received: from localhost ([127.0.0.1])
	by sslproxy03.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xc1sU-000CgQ-2t;
	Fri, 11 Dec 2026 15:45:42 +0100
From: Alexander Stein <alexander.stein@ew.tq-group.com>
To: Ulf Hansson <ulfh@kernel.org>, Frank Li <Frank.Li@nxp.com>,
 Sascha Hauer <s.hauer@pengutronix.de>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>, linux-arm-kernel@lists.infradead.org
Cc: Vitor Soares <vitor.soares@toradex.com>, linux-pm@vger.kernel.org,
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, Lucas Stach <l.stach@pengutronix.de>,
 Advait Dhamorikar <advaitd@mechasystems.com>,
 Marek Vasut <marex@nabladev.com>, Peng Fan <peng.fan@nxp.com>,
 Adam Ford <aford173@gmail.com>, Vitor Soares <ivitro@gmail.com>
Subject:
 Re: [PATCH v2 0/2] pmdomain: imx: fix suspend/resume order of the blk-ctrl
 virtual devices
Date: Fri, 11 Dec 2026 15:45:41 +0100
Message-ID: <13037825.O9o76ZdvQC@steina-w>
Organization: TQ-Systems GmbH
In-Reply-To: <20261126164058.2373605-4-ivitro@gmail.com>
References: <20261126164058.2373605-4-ivitro@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-Virus-Scanned: Clear (ClamAV 1.4.7/28208/Fri Dec 11 07:28:04 2026)

Hi,

=46WIW now:
Tested-by: Alexander Stein <alexander.stein@ew.tq-group.com> # TQMa8MPxL/MB=
a8MPxL

Best regards,
Alexander
=2D-=20
TQ-Systems GmbH | M=C3=BChlstra=C3=9Fe 2, Gut Delling | 82229 Seefeld, Germ=
any
Amtsgericht M=C3=BCnchen, HRB 105018
Gesch=C3=A4ftsf=C3=BChrer: Detlef Schneider, R=C3=BCdiger Stahl, Stefan Sch=
neider
http://www.tq-group.com/


