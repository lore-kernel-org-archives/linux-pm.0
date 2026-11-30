Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796070983;
	b=4zKycKMMpa+qXbqxbsGuuTdXsVLwNE5DIfErpoQnsF7O7vfZauvxf+acvnMyumY85Oek
	 RX18/yeA7RwD7B+H2G03+47vdh5exxXlHuYzJYLT2nJgRMFlT0bJAf/JhtQnN+PCOX8/3
	 5UTIc0vv5krY4QYpqrUcIDpbvwqND59FgMQAlBiRQ0FCk744WetZuDr+nOsM3JTACA6fO
	 33otbO7+zOdBoK+jscGnrhhCbLKbx0u23HkkbD+xbP1stryryzSN22zIx8HijPtEpkrbG
	 fOUxdhCtZi+cNuz2egmQtgtv2gEWRHMkADWcrH56LporNAWtcVFaOShZngN6zVepbYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796070983;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=rZ8+JjA6Xvpoa3w70aDb9OzyqTRHtsCkQSelIA+0iIA=;
	b=zyQc/8aMK4YxksX4b1PSIBfSBqKFiBvNnVEkRomOtUbDteg7bcqMu7QzhcBG3jh7qWf0
	 lqc01HFQBMQGN0JKPkPlGZIOvV+IsSz6YlJEfD1h6jhBHN7IN2QbXEx8ndwlE9+M55bnt
	 +Efm4OuYJalysEQfDt34VqNcWVFmXmdrRvvn9WZpz69O9T5VRGzL20qcvriQoOJgs871w
	 A/6y80z46+V9qdMLXQteRjiPz1KSDA52TpU53abPJPspTxRNzyLqVuLLpPIHumeNHBQKC
	 8qEjXOAHALn2TSrsIrPOJeNnPWT3OeeSBxX+fdenoZJurShE4QsQ7w3BafUvqv3huYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Z+SCLSIY;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE8D5606A331
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 20:36:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE8D5606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Z+SCLSIY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796070981;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rZ8+JjA6Xvpoa3w70aDb9OzyqTRHtsCkQSelIA+0iIA=;
	b=Z+SCLSIYKgTfPawCvrjagtfnenOrBHTAUnSxkyDs025kdBaKZ2G73euTNpNdGOu915+z5d
	XqKZS+WZS16JtWnx7RVAr+U/JQRnCvxbGZqFV1yqtudTsaTHMYlifWnSz71EwizDyppQrC
	uyQzve2J4mLhoNV52LoJCmzt+eVX8oc=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-636-siEqc_MkM5uXIN1NjkQNCg-1; Mon,
 30 Nov 2026 20:36:18 +0000
X-MC-Unique: siEqc_MkM5uXIN1NjkQNCg-1
X-Mimecast-MFC-AGG-ID: siEqc_MkM5uXIN1NjkQNCg_1796070975
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 078971955E7C;
	Mon, 30 Nov 2026 20:36:15 +0000 (UTC)
Received: from dechen-thinkpadp1gen8.rht.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id E9706588;
	Mon, 30 Nov 2026 20:36:13 +0000 (UTC)
From: Dennis Chen <dechen@redhat.com>
To: Zhang Rui <rui.zhang@intel.com>
Cc: Dennis Chen <dechen@redhat.com>,
	linux-pm@vger.kernel.org,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Subject: Re: TCC cooling on Meteorlake
Date: Mon, 30 Nov 2026 15:35:49 -0500
Message-ID: <20261130203550.81057-1-dechen@redhat.com>
In-Reply-To: <17a637f633a7560ca87d7461fc56632e5f9e41cc.camel@intel.com>
References: <17a637f633a7560ca87d7461fc56632e5f9e41cc.camel@intel.com>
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
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95

Hi,=0D
=0D
Since this thread was posted, ARL/WCL/PTL/NVL IDs were added but MTL and=0D
LNL still have no entries.=0D
=0D
Is there a technical reason to keep MTL and LNL out, or did those two=0D
entries just fall through the cracks?=0D
=0D
I have LNL systems that I can test patches on if that helps.=0D
=0D
Thanks,=0D
=0D
Dennis Chen=0D

