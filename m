Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797284197;
	b=bKg/FQ/Gm6clsz3GfZjlNNfbXbzwrRS1lSDQbdXoUZHlbOKtq+UD8Nm+RvgRjMxvHmxw
	 poRQG+z4b2H20Zvi+2JwmiXCiqC/KcDLwvxxrDmGmiTJPwc+jdxrK9YosrssvK3soUbwc
	 WfEwpgHopTvAXtpIVJ+iy7pOgOCWkAMadj6Zj9E0FvpDN7TsXDjvQK6E2i1qg5InLuz+t
	 h3489+fuet6gz0sQLfNhPBP3ZLxeRMmJvq6lJ/mf9Ws/HJfeCv9rLQF/oCbo9vMhvg1Bm
	 wskuh8YNvZla3+YBHqcKdfFmhOrW4Yy8H4GEyGy5ijPMjchOkgojANDpMDZV7G3pPQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284197;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=upvGKeWxugEADHegh0PxRiLe/AceBrKAGu/eY5A+ggs=;
	b=2hbjK8GNTrsJa4K2w+QEu7it1z/8PfLkmSXSGvOJClvZlty40YQmI5Vy55zCubvRNyjS
	 pYLb0ysasMXXDUDe6G58HTIucDHiKUm7Kq1zIdkKNI7c4VtYue/Ggsp9zWlSgrpK+OghP
	 0uMhw0WP28vTIBa9+2Phgvz9uipa8Vm+BvRKkVlaaHSvXbZrVgLMV8f4kgt4dktBZhjyM
	 JT9O4KcQeyAck4A1ZpMr83ocJr1IZvhtigx0EjIXnDq2nC3ukSRRY/PL+/pQSAfJWPDuW
	 3zuWJQuKI3zyCa6KQ6/k3S5gZxQN3rVhqRUgB/rFa0AWBUQw8aILjMA/8BPQ4Xp/JUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="eKUoVu/H";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=KwwLDpOf;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0049606A331
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 21:36:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0049606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eKUoVu/H;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=KwwLDpOf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797284195;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=upvGKeWxugEADHegh0PxRiLe/AceBrKAGu/eY5A+ggs=;
	b=eKUoVu/HlIXXoA18bqTO5dRsCeYaK5PNx/YenTooepRyzZ04sjw0iz6sHEJ6Vx5zxm5heU
	NAT14iNNAPc7pvDTh2C21dJ36otJJkV8wUDI+XrXiAr89v58EFZOJsWN2CTAT672rz7tmR
	WxKw4Bn7Jv0AL8iAxVHcWkUouubNaMY=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-468-YQtkfCqkMtKq3PCnjWljuA-1; Mon, 14 Dec 2026 21:36:33 +0000
X-MC-Unique: YQtkfCqkMtKq3PCnjWljuA-1
X-Mimecast-MFC-AGG-ID: YQtkfCqkMtKq3PCnjWljuA_1797284192
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4e3359d4d4eso31131f8f.2
        for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 13:36:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797284192; x=1797888992; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=upvGKeWxugEADHegh0PxRiLe/AceBrKAGu/eY5A+ggs=;
        b=KwwLDpOfbXyiOSO1mdLTyOkImDZzlec5kOylw+aRCV3ZmCS80ThNNm6p1PlXDdJTOJ
         FhaBXE8CRE3uP9Zz2AgLb1Sjla+8C0GhpRZWDkr7CMRZB4e8jEry8OjLuk/gh1kwz+Q0
         sYfEKpfh+CSsQDFOQIHl6TymT4oOMa8rm/UUVUzhMN/J/z7iuVk62KO318+nnNjINmle
         SIJu5It1uhn9ch3Y1zci4qDx3lvq2EZZnjfmQeZhZbFzE1vkICADZJFyO79ojMUTHMyW
         4GRVi2bmc3xiJMZbFJ6Xct/OpZSVsgN4Sj+16RDJg3+LXuFuRvu7FG0ZJc2BsGnl+0dh
         FNYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797284192; x=1797888992;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=upvGKeWxugEADHegh0PxRiLe/AceBrKAGu/eY5A+ggs=;
        b=jTZqOC1elHZdi4ROXB6SPCW5d1ieij+S0mrO5QSrpAtathmre2FxnpjrD1oD6yrThn
         2CRhjgXAjxIQ+7ke25WSWrfuckE2QsWu+CL4ZEMQb7USaTleyJXS0MeYujwgah8KXlsR
         a770BeQhCKJZV3i57Sh+GCqFy3anVX2MdwQd7jvqBs/UCC6jJMM6Hn6gyi588YvQW9F1
         7jYZovOrmHZNg51eKTgGNcuuG1ygYTpaHp68Nf8Tlen5msl/YIBD0TfhnFuKQpYeksKN
         Y7ZfXFZwNEZM9mA9U/pDvVHb69Snba3pR+D6+FARW/Ep4VcY7fSVVveTgH/dp1daTyps
         e+uQ==
X-Forwarded-Encrypted: i=1; AL+hErGQpw6Vb85INgEFlpIM/AHWhVpRhmvss0fz6sutyqfqruz+A8VtvfpSPD0qEDbo+nwLbR6akQErZQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGLw68hoWmhRWbhvFb30EPVvoZdo8ffANTIkRTzfiGotanWgiqT
	GUS4fK+rTK0RC1A++TpzPNDJbGhfykrmsbJ1nRmtzITBH2cGqqF5I73hlQkRIgo0hFug5ayXAdp
	bcmFRTSS7iC3tw2s8pgmzs8VRMCl/P4SATySCvKVH9N5w5RBUzrN6ZlnH7wvP
X-Gm-Gg: AZFdTZcCkkW0UjspVGmuT4cP10DCZh5zAua3egRSPsLEXgrAznPQ6tZSEP677KuGpP0
	eOfdMrJq8nyuSYYuW52UaCQJG7eRGgtj7oTyp9QjFrFZPrYFsfkpjVdAql56kYcuLX7kuN4aQI5
	+0KfCiniAVEXEGVJ4yYWHnkGI12IkJTYet2Osc+OafQzTMC5rLP6jtehHxLVTe8hsTdG8t8DS0p
	itOLrJkxx6xW0zXYAcHJcJrX7Kn8oIYI9za5fkj4z6d/PAPouFEowBa0Wxb8ZzlZ2BzrvNBX/SG
	JjuI0aNQGJZH/S/5RZoHgpFUoHzqdwR24anhiExMh3Qjx9SJ4nolCkHk8bVPePAL0X58eOKwxfO
	QYQ8P5MEaP6Xe3fe2aOaIgJEh18Xy+HQ28fo2BkL1xw==
X-Received: by 2002:a5d:588d:0:b0:4ab:6077:32a5 with SMTP id ffacd0b85a97d-4e5588f3344mr12842892f8f.30.1797284192195;
        Mon, 14 Dec 2026 13:36:32 -0800 (PST)
X-Received: by 2002:a5d:588d:0:b0:4ab:6077:32a5 with SMTP id ffacd0b85a97d-4e5588f3344mr12842863f8f.30.1797284191698;
        Mon, 14 Dec 2026 13:36:31 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e90487c8e5sm486277f8f.48.2026.12.14.13.36.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:36:31 -0800 (PST)
Date: Mon, 14 Dec 2026 16:36:27 -0500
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
Message-ID: <20261214163247-mutt-send-email-mst@kernel.org>
References: <CAJZ5v0jRD-KAFeH_RSneS9+hbm8K5h9koN7v8wbUG7-34f4f2Q@mail.gmail.com>
 <20261130155348-mutt-send-email-mst@kernel.org>
 <7b6ada93-5fc6-41d7-a6d5-afde4b0b550f@kernel.org>
 <20261214062615-mutt-send-email-mst@kernel.org>
 <edd4b732-9aef-4342-a2d7-53b76a7ec716@kernel.org>
 <20261214125230-mutt-send-email-mst@kernel.org>
 <632c8f66-d614-4f62-90fd-4563bf48c4fb@kernel.org>
 <93b8f781-b259-4fd2-a1e4-73d5367411d7@kernel.org>
 <20261214160746-mutt-send-email-mst@kernel.org>
 <975f5984-8257-404f-83fb-df3c72879069@kernel.org>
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
In-Reply-To: <975f5984-8257-404f-83fb-df3c72879069@kernel.org>

On Mon, Dec 14, 2026 at 10:30:17PM +0100, David Hildenbrand (Arm) wrote:
> On 12/14/26 22:21, Michael S. Tsirkin wrote:
> > On Mon, Dec 14, 2026 at 08:55:27PM +0100, David Hildenbrand (Arm) wrote:
> >> On 12/14/26 20:39, David Hildenbrand (Arm) wrote:
> >>>
> >>> Let's fix it when somebody reports this as a real problem.
> >>>
> >>> NAK
> >>
> >> And just to clarify: primarily because I hate this fix and I don't have the
> >> capacity to think of something that would be clean. It's just not worth it.
> >>
> >> PageReported is stuff for the page allocator to handle, not some random other
> >> subsystems hacking around in page allocator metadata.
> > 
> > Oh I see. You think this can't be reproduced actually.
> > Let's see if I can reproduce the issue.
> 
> I am sure it can. It's just that *nobody cares*.
> 
> An AI found it. Nobody cares.
> 
> We have more important work to do than this.
> 
> -- 
> Cheers,
> 
> David

Alright. But here is the issue. With reporting it's just a perf problem.

But with my zeroing patches exactly same happens to the zeroed flag and
would become a correctness problem and that's a bigger issue, surely? We
are talking memory corruption and a minor information leak.

And if I clear the zeroing flag then hey let's clear the reported flag
as well?


Tell me, if I just add an API in mm along the lines of "prepare page for
hybernation" would that address the issue?

Then mm can do what it wants with page flags in there.



-- 
MST
