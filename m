Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797283304;
	b=nPthzvQORmsnVMS/AJ7UFL3uo7cZtsjAZxO2kBB1+Sikwnu5ibc2ISZwAA+aOtrCKAez
	 sWLgp+Wzs8gs5cCSode9HXWvWH/kJgEKtgwLWnfvrBrMSTPgzHVdbri7e4JCWpWMbXPkp
	 TnSV+NWV7xQ4rtFEd9augcTSO9hIiq3RP30KeIRKOCZmvNyvyh/TXKlIM3fRX7DAoYzGC
	 lO8fC1iXmU2/S7CnIGdUPAq2nIku39xkkxL+URUYyAOrWcuxegx5cgPx5P78L3y0HL3wj
	 vYFkqQt2ugAmro3iSs879Hk+jH/MOrU9FbIKWr7UTDH9EeaZiN/09on2IiWCaGBsWCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797283304;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=XZtEkZCNm7FdAQTZLIWHL9JXYK2Y9PCLAFxq1sT+N3w=;
	b=vtcF4HWfZH3rHwIabn+5zbAW1TaM29T45M28x9HlFGXShfIYZjW+0sSA294DsN/BhPKv
	 HAh46TelbEa4EHztk6Mr36u6RZ4rsCWxmovuvbp1tGkPm8W7J/P6mdZ0ovl/UvgNURb3O
	 yJvWVCnfJXONg/f1nyW97zNy6434lUWHJJj9o+tHBuExl1cUsBFtK7Vx3BaYFoPw9c+fK
	 Ey70wVe9UzAmIwi2KVnN6wUfshsO+tn8tDAzAKAcEBM41i6u2G/gbE/jKkQAWdk7qgMMF
	 L3ZfCSm5FmiUWZmvRdJUHrDxdEnmjX7DiDZ8vOh9tMfcdixXpBW+8dgFrrJo2Pz8x4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DjAegXBb;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=J7EBlXTV;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05233606A326
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 21:21:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05233606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DjAegXBb;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=J7EBlXTV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797283302;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=XZtEkZCNm7FdAQTZLIWHL9JXYK2Y9PCLAFxq1sT+N3w=;
	b=DjAegXBbeV+dTekpujvmWZS7gSm3LzA1xZjRsPmfUzVwYvtUt2y1wfcliRXYuTjCvYmUAV
	MW1PGRADyAUibLyAdVX+00STfLr8uFmLDyZED+UZ9dmcIpgSosHTa7M2o5TsTNzht8qFun
	CHYZTyRA45DOHK9u24mj+xvNO+J73js=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-255-R2IPhTn3PMSPWoBOkm1yIw-1; Mon, 14 Dec 2026 21:21:40 +0000
X-MC-Unique: R2IPhTn3PMSPWoBOkm1yIw-1
X-Mimecast-MFC-AGG-ID: R2IPhTn3PMSPWoBOkm1yIw_1797283299
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4e8c2910d1cso31936f8f.2
        for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 13:21:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797283299; x=1797888099; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XZtEkZCNm7FdAQTZLIWHL9JXYK2Y9PCLAFxq1sT+N3w=;
        b=J7EBlXTV8oBuYz7VS5+ukuoSyZ2/4JX9fwSR8weuFFCGJrAOVlh3ccD2+7NuaMGVSY
         O+L4tzKBy2JeIJd5S15A8mludxupMl6i5O5FGX7gyDojguz/JMdNmspCgMIl+bzc6fkv
         D6fDdtrVm6Dnbdi78jBTsyeR7Hz5G6ixnL4kP3kymYs71BK7705qeDfnSOSVid+Qwy1Y
         /r7+WhZurR4WFus9StIa8BRzzEU9KYVBPDFz2KUGHatlefh38eBSQXVj6lK5q/MoMFqD
         A4soEdXXXNBKourMPLJlcw6Mw8pwXV71xoK5A5v+Cw+g0lKrozxjBy+erGtKdaHjA2bd
         IroQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797283299; x=1797888099;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XZtEkZCNm7FdAQTZLIWHL9JXYK2Y9PCLAFxq1sT+N3w=;
        b=F+KlhS6LANtJBStHWz2LfBVJOAhkKz6eEsOy5XeJdeFFthSZrgzYQ3YzjuQ8wOaGOf
         qd6g4hNrrrQbjkZq+k9mxmtyS5EXn3t/lrcS8okFP9vFkH+OwSufjwDsKlJyyGmKLnZr
         nsyvC3Fc0Pn/ahN+egnODjul+a7K6/L6/iBucMLQOTTdYJvr2rZQ2eosyhY7du25Og49
         516LneHYVcDeEDRGrnWTLEJ//uMUGRG0C4CGM2hXpQg9S33urgrGJWQqS79jgCM4SVnw
         qAOGj+YZC9xfLexFay39vJYcWwb/VpUcKuSxJcW60bZYCKIUP2Lh4xCaA//imZLD3x8z
         iS7Q==
X-Forwarded-Encrypted: i=1; AL+hErEqMGfbJsgYN0gOsr/mcZDh0K/q70qZ5db5ocNEdDVGpnxuMBA+ssbcZevqpjm0BpDKVWX/NnFmWA==@vger.kernel.org
X-Gm-Message-State: AB4q+uG/2yv11CAnntHwVSdYTiJc+N27hed4mc3lXnEwyyV0VfJqZdku
	czpXMfgQi8+cauqyYZJgEWSO0gETt98MyZbe3PonTZlAlk5tN+N5ACc82zo2zNaTAa8AITBCkt2
	fULTpqWEj9iIjNaaZKJMl9dX0RaCE6PO8bRTJscN3KqPna7cEvMx6go57T13V
X-Gm-Gg: AZFdTZemJPfIDyGOVCpKFAQYR/Lc3N/gjiF56Vajb/GASSPSpq7ChnNz4qRUSYgOj5+
	9e8k1x6vZilg6Hv2oLYAqV0+Bz/LnnJKxqa9j6HEXGuxf6j8qqVLnI6vTc1cxG0H4czkORTkIc1
	R8517rFdv6L+cAobm2kKf7jZHiULMNh7NXJzuZbNlOQK127polxv5pbqWnSWKIUI8wvpuBu44M7
	VClRMIetphL5wpkorS9U9ctpu/5kq56dWj6QOSDH8nTtFITX8OnYTK50KBarDiJR+JNdPDaoYNJ
	n3L76+IPDV6jwUcfNnsd7UAZl3wik9ueUkUkKR+ZnWYNz4Eua+kS7PNWg+iSPcO6pUkGbxbIve3
	Hnb9yDilq2sqshMI4+WUokqV4wD+TVQHAsilgVgZpEQ==
X-Received: by 2002:a05:6000:2dc3:b0:491:45bc:d69a with SMTP id ffacd0b85a97d-4e55abafab7mr12128855f8f.44.1797283299377;
        Mon, 14 Dec 2026 13:21:39 -0800 (PST)
X-Received: by 2002:a05:6000:2dc3:b0:491:45bc:d69a with SMTP id ffacd0b85a97d-4e55abafab7mr12128797f8f.44.1797283298763;
        Mon, 14 Dec 2026 13:21:38 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e9043ac945sm458782f8f.38.2026.12.14.13.21.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:21:38 -0800 (PST)
Date: Mon, 14 Dec 2026 16:21:33 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>, linux-mm@kvack.org,
	Andrea Arcangeli <aarcange@redhat.com>,
	Dan Williams <dan.j.williams@intel.com>,
	Dave Hansen <dave.hansen@intel.com>,
	Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>,
	Luiz Capitulino <lcapitulino@redhat.com>,
	Matthew Wilcox <willy@infradead.org>,
	Michal Hocko <mhocko@kernel.org>,
	Nitesh Narayan Lal <nitesh@redhat.com>,
	Oscar Salvador <osalvador@suse.de>,
	Pankaj Gupta <pagupta@redhat.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@suse.cz>,
	Wei Wang <wei.w.wang@intel.com>,
	Yang Zhang <yang.zhang.wz@gmail.com>, wei qi <weiqi4@huawei.com>,
	Len Brown <lenb@kernel.org>, Pavel Machek <pavel@kernel.org>,
	Mel Gorman <mgorman@techsingularity.net>,
	Andrew Morton <akpm@linux-foundation.org>,
	Alexander Duyck <alexander.h.duyck@linux.intel.com>,
	linux-pm@vger.kernel.org
Subject: Re: [PATCH] hibernation: clear PG_reported before saving image
Message-ID: <20261214160746-mutt-send-email-mst@kernel.org>
References: <ffe1dcb7e4c7975e072295af646c69d08f89090d.1796058103.git.mst@redhat.com>
 <CAJZ5v0jRD-KAFeH_RSneS9+hbm8K5h9koN7v8wbUG7-34f4f2Q@mail.gmail.com>
 <20261130155348-mutt-send-email-mst@kernel.org>
 <7b6ada93-5fc6-41d7-a6d5-afde4b0b550f@kernel.org>
 <20261214062615-mutt-send-email-mst@kernel.org>
 <edd4b732-9aef-4342-a2d7-53b76a7ec716@kernel.org>
 <20261214125230-mutt-send-email-mst@kernel.org>
 <632c8f66-d614-4f62-90fd-4563bf48c4fb@kernel.org>
 <93b8f781-b259-4fd2-a1e4-73d5367411d7@kernel.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <93b8f781-b259-4fd2-a1e4-73d5367411d7@kernel.org>

On Mon, Dec 14, 2026 at 08:55:27PM +0100, David Hildenbrand (Arm) wrote:
> On 12/14/26 20:39, David Hildenbrand (Arm) wrote:
> > On 12/14/26 18:53, Michael S. Tsirkin wrote:
> >> On Mon, Dec 14, 2026 at 03:10:16PM +0100, David Hildenbrand (Arm) wrote:
> >>>
> >>> Okay, then there is no need to mess with this for now.
> >>>
> >>> -- 
> >>> Cheers,
> >>>
> >>> David
> >>
> >>
> >> Sorry what does for now mean? Users are unlikely to
> >> discover the bug root cause, things are just a bit
> >> slower for them. I'm not saying we need to
> >> merge this urgently before the merge window, but I'd like
> >> to see the fix in next.
> > 
> > Let's fix it when somebody reports this as a real problem.
> > 
> > NAK
> 
> And just to clarify: primarily because I hate this fix and I don't have the
> capacity to think of something that would be clean. It's just not worth it.
> 
> PageReported is stuff for the page allocator to handle, not some random other
> subsystems hacking around in page allocator metadata.

Oh I see. You think this can't be reproduced actually.
Let's see if I can reproduce the issue.


> -- 
> Cheers,
> 
> David
