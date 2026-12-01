Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135860;
	b=pCNPzgHE84JBuBbw7m2H/apZv18vyIQv9i1Dwd83rj5sE5ukdVCsNc3WYPdwuJIfvVwE
	 hWXPX+RBfP3nqlX9I44YC0VzHJv88EtBYh+2AVw6YJUAWpK1qIM2hB/mJbCYoTzJ950iF
	 6wlPR6PQz2NbXAu21ryqGf/x6bbl2mzaNQXxGMjgOmv1/QIjimvfHomzRNmeQdH/GDfTC
	 GLuzGW/YWoOkg0Irhao2l1/K2RTJQa7a+BZknAr1vfeWMp22LThjyp7HphLeWkwvMrCqZ
	 +lNereEsFuxgtRRTuqJuO2ZFt6XslCE9B3v4VhW5m9FF9t/3LMNxOWHvdP9jk+AqPKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135860;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=l58MWh32YiwcwzhHDzIvSUCJmRrywAtpiy1UBC14aL8=;
	b=lK28c+fn2/qsiifCKMvaYuxsMAUDOg2nAXOsHGiGYfNvSnm5FwPPrWWkT3UBSSqbet3e
	 azjNm0WzZYgnvy/E28HM7Mi6rf5qAVlJW/fyj3tSFpLXUmPAeE+wlqu1opQqs3ev9+iJG
	 L5bdxcPZPKRsHl7JLckyomSGGCi4Vq+tSXP/fcHN3arkzWxBMQA3YDZzfq+xLiXYLdpvZ
	 qyOn186oFCFsB/OaWEY31C31dSuvCK3KPRf1GWAnUNPlXNd3EOcRkETv+C5qDq/2V7paH
	 nnH1eXl9lTyzG+IrlRNJmv7iOLuEBW7nY+1+OBLLmWHXBdqKxJOhHcCtQXDA1vJHyPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=s6ZZfggp;
	arc=none smtp.remote-ip=212.227.17.22
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 947E3606A335
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 14:37:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 947E3606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=s6ZZfggp
DKIM2-Signature:  i=1; m=1; t=1796135857;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PGxpbnV4LXBtQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.de;
 s=s31663417:rsa-sha256:hrRi0VkNcTDZT2oXt004z/gB/Far
   zlbO2YhETmtCyRGSwcxQEbfMwgqI4PE6HBKLdcrhRUyKb+CXU77RxZElN54C7v9Fylq2u0e+/vD
   4S+O9AkHHf93pBrRs7gjGQixs0xXrTVE+gy+5N9MRBlQrPv2G3DkAVw2o6t51wxPM13Pfckkn12
   loQalYkPOmcGhAh6LcaSAmR1Y17udvIioCakF+eav5RGppDA7aNcJymQQ4d90/0io6tssA9HnOK
   otUk659AyRG1EkY0deqY5ImjW1gry0iLdVpRHNT8gHyfch+ApZEXQCDDzZsFV82yyb8dqPEq5X8
   vAI34RVh5TZZMQ==;
Message-Instance:  m=1;
 h=sha256:
   CRfKraKbC5cya6XjWNlvYa+9ZDzHavaKIQSe/8YC+Uk=:
   4vhxbWU8myEdxE7VAJ4CqJ30wnbsjmSYA4h2aOTH6mA=,
  sha512:
   mqMztdpZKzmnWCKlr+9Q5kb0iCTSX0zS5h22shIG4isFUC5nlhjQIDygOy8tUSav64T0W6+teFJWqyZztwz7TA==:
   rJlqqrkEE8HdJAsiE4jZEvd4Lobvk81FJ6jDz0/nLkW2peOX/jc/lDsEcqQ0FlMBYXsqw4P+W3qULpq59pqJWw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796135821; x=1796740621; i=w_armin@gmx.de;
	bh=l58MWh32YiwcwzhHDzIvSUCJmRrywAtpiy1UBC14aL8=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=s6ZZfggpPL4LfKJz6QgMNRmgi047SgZxrAnjAPiFz4oWPbvqpS3jwBq3d3pA9Wlm
	 F/+o2rxNu/5yeHOEJR0jobTmzZXIKerFtZ6xwugQml+tNdkKwIyP0cxu6DKnfr2Tx
	 5kiuAaZGLmNeTLznQkJYR/giFN7yuIFCOBhmjJg8CB8SSF+lNPt59r9SNzS/aXCA1
	 JNtDdbO+7a+bMg61+OTBi+Jx6cAHNtU8h5Jm9vK1V/FCrcfpuTdtf+IvGYUCNxDQA
	 UH2cIDPahKF9deFAO0s/x/0TNHnmC/WJdzN2baTc/D54bu4HZXvZTCMuYm1kxsM4T
	 4ex/1PlP+T+0vx9Hvw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MJE27-1xnRgc2Cbr-00SkEe; Tue, 01
 Dec 2026 15:37:01 +0100
From: Armin Wolf <W_Armin@gmx.de>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bifangknt@qq.com,
	nicokessler@icloud.com,
	sre@kernel.org,
	linux-pm@vger.kernel.org,
	wse@tuxedocomputers.com
Subject: [PATCH v3 0/9] platform/x86: uniwill-laptop: Complete battery support
Date: Tue,  1 Dec 2026 15:34:36 +0100
Message-ID: <20261201143645.312632-1-W_Armin@gmx.de>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:JBT5nL9Dcq0PacP+hXhcSufFdQ59+Lp1bbjiNilPru7obHUBBCV
 NfQMg/xYVfE9w2KC/q1zpzo7JQWngBsNvOUsbQMB/ahEYg+dA9/VFP/9GKv3RkPQ95B4dCA
 lZB7fPVLsX3MXwDFLk45Aj0JnODffr/lKK+ZZEKUjbz6th61B2HI3XmlvhkYexDpqbekcxc
 cfRtrgDhLWKy18TYijF4w==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:rly3ZgWGVo8=;FVlh+bhA3fbYZ8ie1xSxlt4epcK
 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
 Upvi07v43O6RQGOdGZMnA=

According to the work item for upstreaming the out-of-tree
tuxedo-drivers package, the mainline uniwill-laptop driver still does
not allow userspace to read the cycle count and raw capacity of the
battery, preventing Tuxedo Computers from switching over to the
mainline driver (among other things).

This patch series aims to add the missing battery-related bits. The
first two patches extend the power supply subsystem, while the third
patch uses the new API to expose the battery cycle count on devices
where this not already being done by the ACPI firmware itself. The
fourth patch also exposes the raw battery capacity using a custom
sysfs attribute below the battery power supply device. The fifth
patch only does some generic sysfs-related cleanup, while the last
three patches add support for new devices based on user reports.

All patches have been tested on a TUXEDO InfinityBook Pro 14 Gen10 AMD
and appear to work without issues.

Link: https://gitlab.com/tuxedocomputers/development/packages/tuxedo-drive=
rs/-/work_items/253

Changes since v2:
- add Reviewed-by tags
- fix minor issues reported by Sashiko

Changes since v1:
- fix error handling inside patch 5

Armin Wolf (9):
  power: supply: core: Add power_supply_has_property_direct()
  power: supply: Enable struct power_supply_ext to be construct
    dynamically
  platform/x86: uniwill-laptop: Report battery cycle count
  platform/x86: uniwill-laptop: Expose battery health and cycle count on
    all devices
  platform/x86: uniwill-laptop: Expose raw battery capacity to userspace
  platform/x86: uniwill-laptop: Mark sysfs attributes as const
  platform/x86: uniwill-laptop: Add support for MECHREVO Yilong15Pro
  platform/x86: uniwill-laptop: Add MECHREVO JIAOLONG Series-X6xR55xK
  platform/x86: uniwill-laptop: Add support for XMG EVO 14 (E25)

 .../ABI/testing/sysfs-driver-uniwill-laptop   |  11 +
 drivers/platform/x86/uniwill/uniwill-acpi.c   | 269 ++++++++++++------
 drivers/power/supply/power_supply_core.c      |  29 +-
 include/linux/power_supply.h                  |   3 +-
 4 files changed, 223 insertions(+), 89 deletions(-)

=2D-=20
2.56.1

